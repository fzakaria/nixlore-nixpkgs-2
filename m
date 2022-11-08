From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: build with `MOZ_REQUIRE_SIGNING = ""`
Date: Tue, 08 Nov 2022 05:11:22 +0000
Message-ID: <199134.c1306643806@nixpkgs.nixlore.dev>
In-Reply-To: <199134@nixpkgs.nixlore.dev>
References: <199134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199134#issuecomment-1306643806
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> setting it to 0 failed quickly. nix log:
>
> ```
> 0:06.37   File "/build/firefox-106.0.3/configure.py", line 350, in <module>
>  0:06.37     sys.exit(main(sys.argv))
>  0:06.37   File "/build/firefox-106.0.3/configure.py", line 132, in main
>  0:06.37     sandbox.run(os.path.join(os.path.dirname(__file__), "moz.configure"))
>  0:06.37   File "/build/firefox-106.0.3/python/mozbuild/mozbuild/configure/__init__.py", line 516, in run
>  0:06.37     self._value_for(option)
>  0:06.37   File "/build/firefox-106.0.3/python/mozbuild/mozbuild/configure/__init__.py", line 621, in _value_for
>  0:06.37     return self._value_for_option(obj)
>  0:06.37   File "/build/firefox-106.0.3/python/mozbuild/mozbuild/util.py", line 1061, in method_call
>  0:06.37     cache[args] = self.func(instance, *args)
>  0:06.37   File "/build/firefox-106.0.3/python/mozbuild/mozbuild/configure/__init__.py", line 656, in _value_for_option
>  0:06.37     value, option_string = self._helper.handle(option)
>  0:06.37   File "/build/firefox-106.0.3/python/mozbuild/mozbuild/configure/options.py", line 593, in handle
>  0:06.37     ret = option.get_value(arg, origin)
>  0:06.37   File "/build/firefox-106.0.3/python/mozbuild/mozbuild/configure/options.py", line 450, in get_value
>  0:06.37     raise InvalidOptionError(
>  0:06.37 mozbuild.configure.options.InvalidOptionError: MOZ_REQUIRE_SIGNING takes 0 values
> *** Fix above errors and then restart with "./mach build"
> ```
>
> it has to be something which turns into the empty string when converted to an environment variable. the existing check in <pkgs/applications/networking/browsers/firefox/wrapper.nix> is correct:
>
> ```nix
>       requiresSigning = browser ? MOZ_REQUIRE_SIGNING
>                      -> toString browser.MOZ_REQUIRE_SIGNING != "";
> ```
Ah, `toString false` evaluates to an empty string.
```
nix-repl> :p toString false
""

nix-repl> :p toString true 
"1"
```
So `MOZ_REQUIRE_SIGNING="";` would be slightly simpler?
