From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Thu, 11 Feb 2021 20:24:38 +0000
Message-ID: <106901.c777766264@nixpkgs.nixlore.dev>
In-Reply-To: <106901@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#issuecomment-777766264
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

helm plugin list on this project
 ```
  myHelm = final.wrapHelm final.kubernetes-helm-unwrapped {
    plugins = with final.kubernetes-helmPlugins; [ helm-s3 helm-secrets helm-diff ];
  };
```
returns:
```
NAME   	VERSION	DESCRIPTION                                                                                
diff   	3.1.3  	Preview helm upgrade changes as a diff                                                     
s3     	0.10.0 	The plugin allows to use s3 protocol to upload, fetch charts and to work with repositori...
secrets	3.4.1  	This plugin provides secrets values encryption for Helm charts secure storing   
```

I think it's already useful and maybe we can do changes incrementally and do the tests later on..
