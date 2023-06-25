From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lemmy
Date: Sun, 25 Jun 2023 19:25:27 +0000
Message-ID: <101777.c1606228317@nixpkgs.nixlore.dev>
In-Reply-To: <101777@nixpkgs.nixlore.dev>
References: <101777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101777#issuecomment-1606228317
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi, I just looked at the available options for NixOS 23.05 and noticed that there is no way of adding secret configuration options from a file to prevent them from being stored in the Nix store. Since there are passwords for email, admin and the database it would be nice if this was possible.
> 
> `LEMMY_DATABASE_URL` can be loaded from an env variable, and I've made a pr to allow `LEMMY_SMTP_PASSWORD` too!
> 
> Also, the admin pass doesn't have to be in the config, it can be in the database.

Thanks you for your contribution, I totally forgot about `EnvironmentFile=`.

The only problem is the admin password (since I don't know how to declaratively set it in the db) which probably can be loaded from an env variable too in the future.

I think the new option is still useful since it allows to secure arbitrary config options and  if not used does not incur any overhead.
