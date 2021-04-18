From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fosspay: init at unstable-2020-12-02
Date: Sun, 18 Apr 2021 14:42:29 +0000
Message-ID: <119750.r638337380@nixpkgs.nixlore.dev>
In-Reply-To: <119750@nixpkgs.nixlore.dev>
References: <119750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119750#pullrequestreview-638337380
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for choosing to contribute to nixos! It looks like you have a good start but there are a few things I'd like to mention about your module. I decided it might be helpful to hack on your code a little bit and show you my take on the module, which you can see [here](https://github.com/NixOS/nixpkgs/commit/02ad3ca3873d2935e29862937f90f7f62ff678b5).

A few points:
- As you mentioned secrets are an issue with the nix store. We should create a nixos option for every type of secret, for the most part.
- I replaced your configuration file stuff with a `settings` option to give more flexibility to the sysadmin.
- The user needs to put this behind a reverse proxy like `nginx`. Did you want to configure that for the user, or leave it up to them?
- You don't run the `fosspay` `cronjob.py` script at all.
- I'm not familiar with this software, but you see to diverge from the rough suggestion on how to write the [systemd unit](https://git.sr.ht/~sircmpwn/fosspay/tree/master/item/contrib/fosspay.service). Can you discuss your approach vs using `gunicorn`?
- You shouldn't muck around with a users `services.postgresql.authentication` unless you have very good reason to do so. In this case I'm not convinced you do.
- You don't allow external databases, but I have put in some code which allows this (though needs to be finished, I just roughed in the idea).

Please let me know if you have any questions or need help. The code I posted was really a starting point and hasn't been tested, etc... It is just to convey a few ideas.
