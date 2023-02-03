From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews: Crashes in GNOME
Date: Fri, 03 Feb 2023 18:31:01 +0000
Message-ID: <140853.c1416247760@nixpkgs.nixlore.dev>
In-Reply-To: <140853@nixpkgs.nixlore.dev>
References: <140853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140853#issuecomment-1416247760
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to add an ews account successfully, but I'm hitting the same crash as soon as I add a Task. (The account didn't have any tasks before, so maybe that's the condition)
After:

```nix
{
  systemd.user.services.evolution-calendar-factory.environment.XDG_DATA_DIRS =
    pkgs.glib.makeSchemaDataDirPath pkgs.evolution pkgs.evolution.name;
}
```

… the crash doesn't happen anymore.
I can add, delete and sync server additions/deletions without issues so far.
I'm failing to understand the patching business in https://github.com/NixOS/nixpkgs/pull/190960, so I'm not sure if that work around is wise. @symphorien ?
