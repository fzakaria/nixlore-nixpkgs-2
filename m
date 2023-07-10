From: "jboynyc" <jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croodle: init at 0.6.2
Date: Mon, 10 Jul 2023 19:28:53 +0000
Message-ID: <242287.rc1258771985@nixpkgs.nixlore.dev>
In-Reply-To: <242287.rc1257937917@nixpkgs.nixlore.dev>
References: <242287@nixpkgs.nixlore.dev> <242287.rc1257937917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242287#discussion_r1258771985
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/croodle/default.nix b/pkgs/servers/web-apps/croodle/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +       */
> +      'debug' => getenv('CROODLE__DEBUG') ?: ${lib.boolToString debug}
> +    );
> +  '';
> +
> +in
> +
> +stdenvNoCC.mkDerivation rec {

Sure thing. Right now, the `dataDir` and `debug` options can be overridden because they appear in the derivation argument set:  
```
{ lib
, fetchurl
, nixosTests
, stdenvNoCC
, writeText
, dataDir ? "/var/lib/croodle"
, debug ? false
}:

let
  configFile = ...
in
stdenvNoCC.mkDerivation (finalAttrs: { ...
```

If I'm understanding the finalAttrs pattern, I could also do the following:

```
{ lib
, fetchurl
, nixosTests
, stdenvNoCC
}:

stdenvNoCC.mkDerivation (finalAttrs: { ...
  dataDir = "/var/lib/croodle";
  debug = false;
```

Then I could access the values of `finalAttrs.dataDir` and `finalAttrs.debug` during the patch phase to write the configuration file. They would still be overrideable because of how the derivation wrapped in a lambda works.

Is my understanding correct and would you suggest I do so?
