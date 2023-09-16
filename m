From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manuf: init at 1.1.5
Date: Sat, 16 Sep 2023 08:07:55 +0000
Message-ID: <255080.rc1327924242@nixpkgs.nixlore.dev>
In-Reply-To: <255080.rc1327875722@nixpkgs.nixlore.dev>
References: <255080@nixpkgs.nixlore.dev> <255080.rc1327875722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255080#discussion_r1327924242
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manuf/default.nix b/pkgs/development/python-modules/manuf/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  passthru.tests = {
> +    testMacAddress = runCommand "${pname}-test" {} ''
> +      ${python3.pkgs.manuf}/bin/manuf BC:EE:7B:00:00:00 > $out
> +      [ "$(cat $out | tr -d '\n')" = "Vendor(manuf='ASUSTekC', manuf_long='ASUSTek COMPUTER INC.', comment=None)" ]
> +    '';
> +  };
> +

I don't think that the main python file imports anything outside the standard library. Of course, I can make a check that standard library has all imports required if it is necessary.

Although tests have some required packages, but they are turned off.
