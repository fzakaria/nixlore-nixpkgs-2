From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Fri, 12 Feb 2021 18:51:26 +0000
Message-ID: <106901.c778382961@nixpkgs.nixlore.dev>
In-Reply-To: <106901@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#issuecomment-778382961
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to avoid the breaking change, perhaps we could do something like this instead:

```nix
{
  kubernetes-helm = callPackage ../applications/networking/cluster/helm { };

  wrapHelm = callPackage ../applications/networking/cluster/helm/wrapper.nix { };

  kubernetes-helm-wrapped = wrapHelm kubernetes-helm {};
}
```
