From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Wed, 02 Dec 2020 09:36:13 +0000
Message-ID: <105098.c737111023@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#issuecomment-737111023
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I follow here. The substack entries could refer to another services rules like this, but I'm not sure that's what you mean...
> 
> ```
> security.pam.services.foo.entries = {
>   auth = [{
>     control = "substack";
>     entries = security.pam.services.bar.entries.auth;
>   }]
> }
> ```

What I meant is that your `bar` service would end up in `/etc/pam.d/bar` anyway, so for your `foo` service, you could do:

```
security.pam.services.foo.entries = {
  auth = [{
    control = "substack";
    path = "bar";
  }];
};
```
