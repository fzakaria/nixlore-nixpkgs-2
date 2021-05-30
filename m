From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 30 May 2021 18:15:42 +0000
Message-ID: <119110.c851039995@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-851039995
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Command `nixos-option --recursive services.peertube.settings` does not display the necessary parameters to configure the service:
> 
> ```
> services.peertube.settings = «not defined»;
> ```
> 

This only works when you have set the `peertube.settings` option on the system you're executing this command on. As the manual `man nixos-option` specifies this prints the actual properties of the current system. So you are using the tool in a way it is not directly intended and as there is `man configuration.nix` as a better tool I don't think it's important that this works.

> I think the current variant of the parameters is optimal.

Well I disagree. I think we should keep this as close to upstream as possible and also make it unambiguous where to specify options.

I assume we can only *potentially* resolve this with the opinion of somebody else.
