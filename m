From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Fri, 20 Nov 2020 23:16:38 +0000
Message-ID: <104419.rc528019709@nixpkgs.nixlore.dev>
In-Reply-To: <104419.patch.f5d54c88ed26@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.patch.f5d54c88ed26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r528019709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/shellhub-agent/default.nix b/pkgs/applications/networking/shellhub-agent/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.AgentVersion=v${version}" ];
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "ShellHub is a modern SSH server for remotely accessing Linux devices via command line (using any SSH client) or web-based user interface, designed as an alternative to _sshd_. Think ShellHub as centralized SSH for the the edge and cloud computing.";
> +    homepage = "https://shellhub.io/";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.otavio ];

```suggestion
    maintainers = with maintainers; [ otavio ];
```
