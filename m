From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app2: init at 2.1.2
Date: Tue, 25 Jul 2023 09:35:21 +0000
Message-ID: <243049.rc1273270737@nixpkgs.nixlore.dev>
In-Reply-To: <243049.rc1272243467@nixpkgs.nixlore.dev>
References: <243049@nixpkgs.nixlore.dev> <243049.rc1272243467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243049#discussion_r1273270737
X-GitHub-Login: 999eagle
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

As far as I can tell, no, we do not. `nitrokey-app2` runs and works fine without any of these features. The features there are only required for the full tests of `pyqt5-stubs`.
