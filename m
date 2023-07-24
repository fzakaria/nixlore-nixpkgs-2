From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app2: init at 2.1.2
Date: Mon, 24 Jul 2023 13:10:45 +0000
Message-ID: <243049.rc1272243467@nixpkgs.nixlore.dev>
In-Reply-To: <243049.patch.246013fb2537@nixpkgs.nixlore.dev>
References: <243049@nixpkgs.nixlore.dev> <243049.patch.246013fb2537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243049#discussion_r1272243467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pyrcc5 nitrokeyapp/ui/resources.qrc -o nitrokeyapp/ui/resources_rc.py
> +    for ui_file in nitrokeyapp/ui/*.ui; do
> +      pyuic5 --from-imports $ui_file -o ''${ui_file%ui}py
> +    done
> +  '';
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    pyqt5

Do we need some of the features from here https://github.com/NixOS/nixpkgs/pull/239052/files#diff-76a9e1fe3228b06f1d5d91256066a39b6746aa4aaef7bfedde7e039a17a219f4R13-R18 ?
