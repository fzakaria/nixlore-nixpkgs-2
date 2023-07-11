From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitrokey-app2: init at 2.0.1
Date: Tue, 11 Jul 2023 15:10:57 +0000
Message-ID: <239052.rc1259887380@nixpkgs.nixlore.dev>
In-Reply-To: <239052.patch.1dad437933c2@nixpkgs.nixlore.dev>
References: <239052@nixpkgs.nixlore.dev> <239052.patch.1dad437933c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239052#discussion_r1259887380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    self = python';
> +    packageOverrides = final: prev: {
> +      pyqt5 = prev.pyqt5.override {
> +        withConnectivity = true;
> +        withMultimedia = true;
> +        withLocation = true;
> +        withSerialPort = true;
> +        withTools = true;

We should move a full pyqt5 into python-packages otherwise we need to compile two just because another package is slightly different which is rather wasteful https://github.com/NixOS/nixpkgs/blob/5bb032cb23965aa6bb05d2e8327a71eb7fca0251/pkgs/development/python-modules/qtpy/default.nix#L35
