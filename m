From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: read access to /etc/shadow for group shadow
Date: Wed, 17 Mar 2021 18:51:58 +0000
Message-ID: <116644.c801328577@nixpkgs.nixlore.dev>
In-Reply-To: <116644@nixpkgs.nixlore.dev>
References: <116644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116644#issuecomment-801328577
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reply via email, but apparently it didn't work..

I was just thinking if the permissions should be 0440 instead of 0640. Or is there a reason to have the shadow file writable on NixOS?

Also, do you know how to properly set up nginx so that it has access to `/etc/shadow` file? It works if I set `users.extraUsers.nginx.extraGroups = [ "shadow" ]` but I understood that no user should be put to that group (I don't know why) and instead setgid should be used. I tried the following but it didn't work:

```
security.wrappers.nginx = {
  source = "${config.services.nginx.package}/bin/nginx";
  group = "shadow";
};
```

Nginx service didn't seem to have access to the shadow file with this config. (I suppose the wrapper is just added to `/run/wrappers/bin/nginx` and the nginx service doesn't use that. Do you know how it should be set?

EDIT: Ah, found some discussions about my latter question: https://discourse.nixos.org/t/nginx-pam-access-to-etc-shadow/6218/2
