From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using systemd in initrd, journald's configuration is not respected
Date: Sun, 06 Aug 2023 23:25:33 +0000
Message-ID: <244892.c1667002831@nixpkgs.nixlore.dev>
In-Reply-To: <244892@nixpkgs.nixlore.dev>
References: <244892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244892#issuecomment-1667002831
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@queeup If you prefer to rely on documented behavior, you can try this instead:

```Nix
environment.etc = {
  "systemd/journald.conf.d/99-storage.conf".text = ''
    [Journal]
    Storage=volatile
  '';
};
```

This way you only have to specify the value you want for this specific option, rather than all the values in `journald.conf`.

It takes advantage of the documented behavior of prioritizing the values in the drop-ins for local configuration, i.e. the configuration values added to files in `/etc/systemd/journal.conf.d/*` should override the values in `/etc/systemd/journald.conf`.

I can confirm this works for me.
