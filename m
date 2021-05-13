From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-xmpp-alerts: 0.4.2 -> 0.5.1; apply RFC 42
Date: Thu, 13 May 2021 20:22:50 +0000
Message-ID: <100274.rc632081185@nixpkgs.nixlore.dev>
In-Reply-To: <100274.patch.41f448f2fcdd@nixpkgs.nixlore.dev>
References: <100274@nixpkgs.nixlore.dev> <100274.patch.41f448f2fcdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100274#discussion_r632081185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix b/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
> @@ -1,17 +1,37 @@
> [...]
> +    sha256 = "0qmmmlcanbrhyyxi32gy3gibgvj7jdjwpa8cf5ci9czvbyxg4rld";
>    };
>  
> -  propagatedBuildInputs = with pythonPackages; [ slixmpp prometheus_client pyyaml ];
> +  propagatedBuildInputs = [
> +    prometheus-alertmanager
> +  ]
> +  ++ (with python3Packages; [

```suggestion
  ] ++ (with python3Packages; [
```
