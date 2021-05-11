From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 11 May 2021 19:56:28 +0000
Message-ID: <122608.c839080653@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-839080653
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Congrats on the first version!

cheers!

> I've read through the description and scanned parts of the diff. I'll have to take some time to review it thoroughly.
> Some first observations:
> 
> * It seems that you've accidentally duplicated (part of?) the PR description

fixed

> * The [layering pipeline](https://github.com/adrian-gierakowski/nix-docker-custom-layering-strategy-example/blob/6eec668c4ef19b09926d8b53b7003575a115273e/default.nix#L42-L108) is a bit hard to follow. This is an area we have identified at the start of this project to be hard to predict and that it may call for some experimentation. Some complexity is to be expected for an advanced feature, but I expect that we at least improve the readability. For one, the syntax you've used is essentially a raw interface to python. It will be easier to read with a little "DSL" of Nix functions in front of it. Perhaps we can also identify some usage patterns and exploit those to make it more intuitive.

Do you mean something like this:
```nix
let
  layeringPipeline = with pkgs.dockerTools.layeringDSL; compile [
    (subcomponent_out [pkgs.python3])
    (over "rest" (pipe [
      (split_paths [ankisyncd])
      (over "main" (pipe [
        (subcomponent_in [ankisyncd])
        (over "rest" (pipe [
          popularity_contest
          reverse
          (limit_layers 110)
        ]))
      ]))
      (over "rest" (pipe [
        (subcomponent_in [with-env-from-dir])
        (over "rest" (subcomponent_in [pkgs.cacert]))
      ]))
    ]))
  ];
```
instead of 

```nix
let
  layeringPipeline = [
    ["subcomponent_out" [pkgs.python3]]
    ["over" "rest" ["pipe" [
      ["split_paths" [ankisyncd]]
      ["over" "main" ["pipe" [
        ["subcomponent_in" [ankisyncd]]
        ["over" "rest" ["pipe" [
          ["popularity_contest"]
          ["reverse"]
          ["limit_layers" 110]
        ]]]
      ]]]
      ["over" "rest" ["pipe" [
        ["subcomponent_in" [with-env-from-dir]]
        ["over" "rest" ["subcomponent_in" [pkgs.cacert]]]
      ]]]
    ]]]
  ];
```

which is a more tightly formatted version of [this](https://github.com/adrian-gierakowski/nix-docker-custom-layering-strategy-example/blob/119c15a98a16b9b85d676d9ea86ce231d7306d55/default.nix#L42-L104)? 

The "DSL" version is only slightly more readable IMHO, but I guess one benefit it could bring is that the pipeline could be validated within nix and an error could be thrown with a trace pointing exactly at the place which caused it.

> * Given the size, one could _start_ to consider splitting the python code into its own repo. Such a decision must be weighed against the benefits of having it together with the dockerTools Nix code that it's coupled with. Aesthetic reasons are not sufficient to motivate such a split.

I have no preference. Happy to do whatever you (and other maintainers) decide. 

> * One comment in the diff. You've already identified in the TODO that Graham's popularity contest hasn't been moved entirely into the new framework yet.

I copied over the code but haven't touched the original package since I wasn't sure if we should keep it around (within nixpkgs only dockerTools depended on it). I guess it doesn't hurt to implement it in terms of `flatten-references-graph` package in case any code outside nixpkgs depends on it. If you think we should keep it I'm happy to do this.
