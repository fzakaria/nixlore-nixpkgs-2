From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Thu, 18 Jul 2024 08:39:09 +0000
Message-ID: <255783.c2235950967@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2235950967
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We likely should expand NixOS module for kubelet config and codify the solution for `graceful node shutdown` as a sane default. Because everyone will need this. [If this is actually working. I have not tested yet.]

And some other options. It was very tricky to get some of the escaping right. For example:
> --kube-apiserver-arg=${ "'allow-privileged=true'" } \

Having to escape like that is not obvious.
