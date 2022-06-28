From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: recommended-proxy-headers.conf is included both globally and when using proxy_pass
Date: Tue, 28 Jun 2022 23:15:36 +0000
Message-ID: <156956.c1169377643@nixpkgs.nixlore.dev>
In-Reply-To: <156956@nixpkgs.nixlore.dev>
References: <156956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156956#issuecomment-1169377643
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround to opt-out is something like this:

```nix
locations."/" = {
	recommendedProxySettings = false;
	extraConfig = ''
		proxy_set_header X-Forwarded-For "";
	'';
};
```

Of course be sure to revert every setting that you care about.
