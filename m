From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Tue, 02 Jul 2024 07:44:51 +0000
Message-ID: <244803.c2202202172@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-2202202172
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > seems like your flake currently does not export the module at all?
> 
> Sorry about that, that got lost in rebasing. Fixed now.
> 
> > Would you be willing to create a PR for the package and optionally the module too?
> 
> Sure, I can do so soon

You need to remove the "self" attribute, just like I did in [this commit](https://github.com/Pablito2020/server-config/commit/042b0e7357b035ff1b34e45c30e787fde799fea6).

I also noticed that you use your own DB instead of the one declared in your module. This works on your machine, but the default password in the module DB is empty, which Immich doesn't allow. I added a default password in [this commit](https://github.com/Pablito2020/server-config/commit/abe7b67f4807270367b1cec034455602258694e3). This is a quick fix; we can later get it from the module input.

You can test it with the following configuration:

```
  services.immich = {
    enable = true;
    host = "0.0.0.0";
    port = 8080;
    mediaLocation = "/data/immich";
    openFirewall = true;
    environment = {
      DB_USERNAME="immich";
      DB_PASSWORD="password123";
    };
    database.createDB = true;
    secretsFile = config.age.secrets.immichDatabase.path; # Right now this file is empty, since we pass the DB_PASSWORD in environment... Dirty hack as I said.
  };
```

Additionally, we need to fix the permissions of the mediaLocation folder. I had to run:

```
$ chmod -R 0777 /data
```
And voilà! Immich is working on my machine.

Thanks a lot for the module! Coming from your dotfiles, I only needed a bit of tweaking to get it working. Making it an official module won't take much time, though maintaining it might be challenging since Immich evolves quickly and with breaking changes.

Cheers.
