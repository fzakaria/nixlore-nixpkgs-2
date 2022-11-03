From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Thu, 03 Nov 2022 22:24:20 +0000
Message-ID: <199243.rc1013452394@nixpkgs.nixlore.dev>
In-Reply-To: <199243.patch.e363980f5a6b@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev> <199243.patch.e363980f5a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#discussion_r1013452394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh b/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh
> @@ -0,0 +1,14 @@
> [...]
> +_updateGolangSys() {
> +    sed -i '/golang.org\/x\/sys/d' go.mod
> +    cat >>go.mod <<EOF
> +require (
> +    golang.org/x/sys v0.0.0-20220731174439-a90be440212d // indirect
> +)
> +EOF
> +    cat >>go.sum <<EOF

Is this always working? go can be very nity about its vendoring files. What about modules.txt?
