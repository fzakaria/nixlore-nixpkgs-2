From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Tue, 25 May 2021 06:15:16 +0000
Message-ID: <113280.rc638483734@nixpkgs.nixlore.dev>
In-Reply-To: <113280.patch.c58e9d3590b9@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev> <113280.patch.c58e9d3590b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#discussion_r638483734
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vscode.section.md b/doc/languages-frameworks/vscode.section.md
> @@ -0,0 +1,121 @@
> [...]
> +  }];
> +  vscode-with-extensions = pkgs.vscode-with-extensions.override {
> +    vscodeExtensions = extensions;
> +  };
> +in
> +{
> +  environment.systemPackages = [
> +    vscode-with-extensions

I would prefer not to use `vscode-with-extensions` twice
```suggestion
  vscode-with-my-extensions = pkgs.vscode-with-extensions.override {
    vscodeExtensions = extensions;
  };
in
{
  environment.systemPackages = [
    vscode-with-my-extensions
```
