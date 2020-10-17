From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Sat, 17 Oct 2020 08:03:55 +0000
Message-ID: <98093.rc506863534@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.9c17a5448b66@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.9c17a5448b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r506863534
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    substituteInPlace patoolib/util.py \
> +      --replace "path = None" 'path = append_to_path(os.environ["PATH"], "${lib.makeBinPath compression-utilities}")'
> +  '';
> +
> +  checkInputs = [ pytest ] ++ compression-utilities;
> +
> +  # for some reason, zip can't decompress file that doesn't finish by .zip, but patool doesn't take this in account
> +  checkPhase = ''

Per https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/explicit-phases.md 

```suggestion
  preCheck = ''
```
