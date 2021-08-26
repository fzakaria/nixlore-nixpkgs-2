From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Selenium `'geckodriver' executable needs to be in PATH.` while packaging a Python script
Date: Thu, 26 Aug 2021 17:41:54 +0000
Message-ID: <133541.c906611178@nixpkgs.nixlore.dev>
In-Reply-To: <133541@nixpkgs.nixlore.dev>
References: <133541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133541#issuecomment-906611178
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BentonEdmondson: for python application you should use `buildPythonPackage`. An example that also uses selenium:
<https://github.com/NixOS/nixpkgs/blob/2e672ed71afb9d0cea962b694ddb4e63a9ee00eb/pkgs/development/python-modules/splinter/default.nix>

It would be possible to use only `stdenv.mkDerivation` however that would be much work. You would have to wrap all executable withing the proper environment (something you did not do in <https://github.com/BentonEdmondson/benpkgs/blob/main/packages/audible-activator/default.nix>) which `buildPythonPackage` already does for you.

Best way to create a new package in a particular language is to find a similar example  package in the same language and start from there.

Hope this helps.
