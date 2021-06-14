From: "JOOpdenhoevel" <JOOpdenhoevel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add extraPackages option
Date: Mon, 14 Jun 2021 18:16:23 +0000
Message-ID: <126759.c860891183@nixpkgs.nixlore.dev>
In-Reply-To: <126759@nixpkgs.nixlore.dev>
References: <126759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126759#issuecomment-860891183
X-GitHub-Login: JOOpdenhoevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must admit, simply searching for options called `extraPackages` and using this as evidence isn't a good argument! :sweat_smile:

However, I forgot to use my actual evidence and the reason why I'm requesting this option: [`systemd.services.<name>.path`](https://search.nixos.org/options?channel=21.05&show=systemd.services.%3Cname%3E.path&from=0&size=50&sort=relevance&query=systemd.services.%3Cname%3E.path). People who write their systemd services manually can simply add packages to the script's path, but users of the module can't and have to use a different pattern to do the exact same thing. Isn't this exactly what you want to avoid?

Another precedence for a module option that is appended to a systemd option is [`services.borgbackup.jobs.<name>.readWritePaths`](https://search.nixos.org/options?channel=21.05&show=services.borgbackup.jobs.%3Cname%3E.readWritePaths&from=0&size=50&sort=relevance&query=services.borgbackup.jobs.). When your hooks need to modify a path (for example to dump a database or to create a snapshot), you need to add this path to your `readWritePaths`. The pattern of an option to add stuff to the service is already there, and requiring users to use one pattern to add programs and another to add writable paths is again the thing you want to avoid. Sure, there is no other way to add a writable path to the service, but this again is a reason to use the `path` option to keep things consistent within this module.

You may be right that in general this isn't perfect, but in this case this is the better option for local consistency within the module and task.
