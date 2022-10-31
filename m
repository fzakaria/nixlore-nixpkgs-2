From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unflac: init at 1.0
Date: Mon, 31 Oct 2022 13:39:37 +0000
Message-ID: <198572.rc1009430677@nixpkgs.nixlore.dev>
In-Reply-To: <198572@nixpkgs.nixlore.dev>
References: <198572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198572#discussion_r1009430677
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/unflac/unflac.patch b/pkgs/tools/audio/unflac/unflac.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 25281e6..48eaa4b 100644
> +--- a/main.go
> ++++ b/main.go
> +@@ -32,6 +32,8 @@ var (
> + )
> + 
> + func main() {
> ++	os.Setenv("PATH","@path@")

I would prefer [makeWrapper](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper) be used to set $PATH. I don't know of a strict policy on this but I like being able to bypass the shell wrapper if I need to.
