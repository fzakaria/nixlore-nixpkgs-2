From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Wed, 12 Jul 2023 17:37:41 +0000
Message-ID: <242534.rc1261504409@nixpkgs.nixlore.dev>
In-Reply-To: <242534.rc1258407885@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.rc1258407885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1261504409
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  version = "4.3.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/BloodHoundAD/BloodHound/releases/download/v${version}/BloodHound-linux-x64.zip";
> +    sha256 = "sha256-OtQNrbPGAw5WoDeli6+REcx9ajor0CeF89L7Gg44aB0=";
> +  };
> +
> +  rpath = lib.makeLibraryPath [

It fails, by saying it could not resolve 7 dependencies : 
```nix
auto-patchelf: 7 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libnss3.so wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
error: auto-patchelf could not satisfy dependency libnssutil3.so wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
error: auto-patchelf could not satisfy dependency libsmime3.so wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
error: auto-patchelf could not satisfy dependency libnspr4.so wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
error: auto-patchelf could not satisfy dependency libdrm.so.2 wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
error: auto-patchelf could not satisfy dependency libgbm.so.1 wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
error: auto-patchelf could not satisfy dependency libasound.so.2 wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
/nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 87: pop_var_context: head of shell_variables not a function context
/nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 1459: pop_var_context: head of shell_variables not a function context
/nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/bci47w7wd4scax8hq5nhnaqjp87nbi1p-bloodhound-4.3.1.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libsmime3.so wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
       > error: auto-patchelf could not satisfy dependency libnspr4.so wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
       > error: auto-patchelf could not satisfy dependency libdrm.so.2 wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
       > error: auto-patchelf could not satisfy dependency libgbm.so.1 wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
       > error: auto-patchelf could not satisfy dependency libasound.so.2 wanted by /nix/store/pp0agm1frrar1w7lk7ipp7qjkz2flf1s-bloodhound-4.3.1/lib/BloodHound/BloodHound
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       > /nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 87: pop_var_context: head of shell_variables not a function context
       > /nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 1459: pop_var_context: head of shell_variables not a function context
       > /nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/bci47w7wd4scax8hq5nhnaqjp87nbi1p-bloodhound-4.3.1.drv'
```
I did not understand, how to actually use the `--libs` inside the derivation in order to fix this issue.
[Full logs gist](https://gist.github.com/AkechiShiro/6b03c880e9b807a77078c58b9a385b09)
