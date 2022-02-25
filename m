From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial.withExtensions: deprecate phases
Date: Fri, 25 Feb 2022 20:32:47 +0000
Message-ID: <161543.rc815130456@nixpkgs.nixlore.dev>
In-Reply-To: <161543.rc814633638@nixpkgs.nixlore.dev>
References: <161543@nixpkgs.nixlore.dev> <161543.rc814633638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161543#discussion_r815130456
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -180,7 +180,7 @@ in
>          buildInputs = self.buildInputs ++ self.propagatedBuildInputs;
>          nativeBuildInputs = self.nativeBuildInputs;
>  
> -        phases = [ "installPhase" "installCheckPhase" ];

is it really? https://nixos.org/manual/nixpkgs/stable/#ssec-controlling-phases
> ### 6.5.1.1.1. phases
Specifies the phases. You can change the order in which phases are executed, or add new phases, by setting this variable. If it’s not set, the default value is used, which is
$prePhases unpackPhase patchPhase $preConfigurePhases configurePhase $preBuildPhases buildPhase checkPhase $preInstallPhases installPhase fixupPhase **installCheckPhase** $preDistPhases distPhase $postPhases
