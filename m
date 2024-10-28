From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Mon, 28 Oct 2024 09:14:01 +0000
Message-ID: <163024.c2440984152@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-2440984152
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been long enough that I forget what exactly isn't working there. What I really want to enable though is something that looks a bit more like this:

```nix
services.kopia.instances.main = {
  enable = true;
  repository.b2 = { # or "filesystem" or "s3" or "gcs", etc.
    bucket = "my-kopia-backup";
    accountFile = config.age.secrets."kopia/b2/account".path;
    keyFile = config.age.secrets."kopia/b2/key".path;
  };
  policy = { # the global policy, using json + `kopia policy import`
    retention = {
      keepDaily = 7;
      keepWeekly = 5;
      keepMonthly = 12;
    };
  };
  paths = [
    "${config.users.users.me.home}/.config"
    "${config.users.users.me.home}/.local/share"
    "${config.users.users.me.home}/.local/state"
    "${config.users.users.me.home}/Documents"
  ];
  autoRestore = true; # Whether we should restore from backups when the paths do not exist
  schedule = "daily";
};
```

Now that https://github.com/kopia/kopia/issues/2432 has been merged (and with https://github.com/kopia/kopia/pull/4190 hopefully around the corner), I think we might actually be able to realise this!
