From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: read access to /etc/shadow for group shadow
Date: Thu, 18 Mar 2021 07:41:50 +0000
Message-ID: <116644.c801704469@nixpkgs.nixlore.dev>
In-Reply-To: <116644@nixpkgs.nixlore.dev>
References: <116644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116644#issuecomment-801704469
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I now tried:

```
systemd.services.nginx.serviceConfig.SupplementaryGroups = [ "shadow" ];
```

instead of 

```
users.extraUsers.nginx.extraGroups = [ "shadow" ];
```

but with `SupplementaryGroups` config, nginx isn't able to read `/etc/shadow` whereas with `extraGroups` config it is. I can see the following line in the generated systemd service file for nginx:

```
...
SupplementaryGroups=shadow
...
```

I wonder why it doesn't work.. Any ideas?
