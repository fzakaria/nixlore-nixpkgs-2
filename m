From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Fri, 15 Jan 2021 13:02:13 +0000
Message-ID: <100155.c760929239@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-760929239
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli ok, so the SmokePing example was a pretty good choice as it shows some issues this could cause. In that case `defaultText` wasn't enough because another option lacks it as well (which I consider a bug/oversight, but such chains can be pretty difficult to track down):
```
      ownerEmail = mkOption {
        type = types.str;
        default = "no-reply@${cfg.hostName}";
        example = "no-reply@yourdomain.com";
        description = "Email contact for owner";
      };
```

(this option would need something like `defaultText = "no-reply@\${hostName}";` as the module uses in other places)

The fact that this results in an evaluation error is a good thing IMO as this allows us to spot such issues via CI (and even before when testing the changes). But the obvious downside is that the error (message) is pretty difficult to understand when modifying/writing a module (vs. when using the module as a user).
