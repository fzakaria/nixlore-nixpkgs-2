From: "jmatsushita" <jmatsushita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Fri, 19 Feb 2021 09:51:20 +0000
Message-ID: <106901.c781965048@nixpkgs.nixlore.dev>
In-Reply-To: <106901@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#issuecomment-781965048
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works:
```
Darwin ... 19.6.0 Darwin Kernel Version 19.6.0: Mon Aug 31 22:12:52 PDT 2020; root:xnu-6153.141.2~1/RELEASE_X86_64 x86_64
```

Using:
```
  myHelm = pkgs.wrapHelm pkgs.kubernetes-helm {
    plugins = with pkgs.kubernetes-helmPlugins; [ helm-s3 helm-secrets helm-diff ];
  };
```
I get:
```
$ helm plugin list --debug
plugin_list.go:36: [debug] pluginDirs: /nix/store/9zsjb9bqvqzql8jz4ajnklsg3dsbra3k-helm-plugins
NAME   	VERSION	DESCRIPTION
diff   	3.1.3  	Preview helm upgrade changes as a diff
s3     	0.10.0 	The plugin allows to use s3 protocol to upload, fetch charts and to work with repositori...
secrets	3.4.1  	This plugin provides secrets values encryption for Helm charts secure storing
```
