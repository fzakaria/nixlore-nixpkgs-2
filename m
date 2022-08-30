From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:02:31 +0000
Message-ID: <188272.rc958452475@nixpkgs.nixlore.dev>
In-Reply-To: <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958452475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/symlink/symlink.go b/pkgs/build-support/go/gomod2nix/symlink/symlink.go
> @@ -0,0 +1,103 @@
> [...]
> +}
> +
> +func main() {
> +	sources := make(map[string]string)
> +	pkgs := make(map[string]*Package)
> +
> +	{
> +		b, err := ioutil.ReadFile(os.Getenv("sourcesPath"))

```suggestion
		b, err := os.ReadFile(os.Getenv("sourcesPath"))
```
https://pkg.go.dev/io/ioutil#example-ReadFile
