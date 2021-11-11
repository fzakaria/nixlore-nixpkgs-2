From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etc module: make `.text` and `.source` the same priority
Date: Thu, 11 Nov 2021 13:55:31 +0000
Message-ID: <145450.c966321283@nixpkgs.nixlore.dev>
In-Reply-To: <145450@nixpkgs.nixlore.dev>
References: <145450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145450#issuecomment-966321283
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is a good idea and should be applied in more places.

Ideally, we'd also improve the error message. As things stand, it will report a conflicting definition with two locations, one presumably from the user, and the other pointing at the definition in this module, even if it was originally caused by the user or even some other module that sets the `text` value. If we could pass the definition locations of `text`, the module system could return an error message with appropriate context.
I don't think this can be done as of now, but seems to be within the realm of possibility.

Anyway, coming back to "should be applied in more places", we could introduce a function that could add such context to a definition (but currently doesn't), so we can identify this pattern just by grepping for that function name.

Something like
```nix
/*
  mkDerivedConfig : Option a -> (a -> Definition b) -> Definition b

  Create config definitions with the same priority as the definition of another option.
  This should be used for option definitions where one option sets the value of another as a convenience.
  For instance a config file could be set with a `text` or `source` option, where text translates to a `source`
  value using `mkDerivedConfig options.text (pkgs.writeText "filename.conf")`.

  It takes care of setting the right priority using `mkOverride`.
*/
# TODO: make the module system error message include information about `opt` in
# error messages about conflicts. E.g. introduce a variation of `mkOverride` which
# adds extra location context to the definition object. This will allow context to be added
# to all messages that report option locations "this value was derived from <full option name
# which was defined in <locations>". It can provide a trace of options that
# contributed to definitions.
mkDerivedConfig = opt: f: mkOverride
                (opt.highestPrio or lib.modules.defaultPriority)
                (f opt.value))
```
