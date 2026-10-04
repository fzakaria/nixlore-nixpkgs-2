From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sun, 04 Oct 2026 11:01:07 +0000
Message-ID: <122608.c5979262264@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-5979262264
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @adrian-gierakowski i'm definitely enjoying the flexibility your solution provides. I've only had a quick glance on those other docker image layering PRs so i wasn't sure if anything there attempts to provide a general solution.
> 
> One slight annoyance I've had with this PR is that the layering strategy that I've created has ended up being deeply nested, here's a sample from my project:
> 
> ```nix
> let
>   # Helper functions for layering strategy creation
>   popularityHelper = overWhat: layerLimit: [
>     "over"
>     overWhat
>     [
>       "pipe"
>       [
>         ["popularity_contest"]
>         ["reverse"]
>         ["limit_layers" layerLimit]
>       ]
>     ]
>   ];
>   # Note, there seems to be a bug, where the layer creation code fails with
>   #   TypeError: reduce() of empty sequence with no initial value
>   # that seems to be caused by the popularity_contest strategy having a layerLimit
>   # that is higher than the actual number of dependencies in the dependency
>   # subgraph. To work around this, try decreasing the layerLimitForRest argument.
>   splitFromMain = splitWhat: layerLimitForRest:
>     let mainProcessingStrategy =
>       if layerLimitForRest > 0
>         then
>           [
>             ["subcomponent_in" splitWhat]
>             (popularityHelper "rest" layerLimitForRest)
>           ]
>         else
>           [
>             ["subcomponent_in" splitWhat]
>           ]
>       ;
>     in [
>       "over"
>       "main"
>       [
>         "pipe"
>         mainProcessingStrategy
>     ]
>   ];
> 
>   layeringPipeline = [
>     ["subcomponent_out" [models]]
>     [
>       "over"
>       "rest"
>       [
>         "pipe"
>         [
>           ["split_paths" [cudatoolkit]]
>           (splitFromMain [cudatoolkit] 10)
>           (popularityHelper "common" 30)
>           [
>             "over"
>             "rest"
>             [
>               "pipe"
>               [
>                 ["split_paths" [gateway]]
>                 (splitFromMain [gateway] 1)
>                 # (popularityHelper "common" 30)  # cannot use this because of TypeError: reduce() of empty sequence with no initial value
>                 [
>                   "over"
>                   "rest"
>                   [
>                     "pipe"
>                     [
>                       ["split_paths" [segmenter]]
>                       (splitFromMain [segmenter] 1)
>                       # (popularityHelper "common" 30)  # cannot use this because of KeyError: 'common'
>                       [
>                         "over"
>                         "rest"
>                         [
>                           "pipe"
>                           [
>                             ["split_paths" [translator]]
>                             (splitFromMain [translator] 4)
>                             # (popularityHelper "common" 30)
>                             [
>                               "over"
>                               "rest"
>                               [
>                                 "pipe"
>                                 [
>                                   ["split_paths" [marian-server]]
>                                   (splitFromMain [marian-server] 2)
>                                   # (popularityHelper "common" 30)
>                                   [
>                                     "over"
>                                     "rest"
>                                     [
>                                       "pipe"
>                                       [
>                                         ["split_paths" [pkgs.python38Packages.supervisor]]
>                                         # (splitFromMain [pkgs.python38Packages.supervisor] 10)
>                                         # (popularityHelper "common" 30)
>                                         [
>                                           "over"
>                                           "rest"
>                                           [
>                                             "pipe"
>                                             [
>                                               ["subcomponent_out" [gateway_conf translator_conf supervisord_conf]]
>                                               # (popularityHelper "rest" 5)
>                                             ]
>                                           ]
>                                         ]
>                                       ]
>                                     ]
>                                   ]
>                                 ]
>                               ]
>                             ]
>                           ]
>                         ]
>                       ]
>                     ]
>                   ]
>                 ]
>               ]
>             ]
>           ]
>         ]
>       ]
>     ]
>   ];
> in {} # ...
> ```
> 
> Maybe I'm using it wrong, but it would be cool if I could avoid all the nesting here and instead have something that looks more linear and somehow _automatically pipes_ the "rest" part to the next step (avoiding "over").

I addressed

> (popularityHelper "common" 30)  # cannot use this because of KeyError: 'common'

within https://github.com/NixOS/nixpkgs/pull/570081
