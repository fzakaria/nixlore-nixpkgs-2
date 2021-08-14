From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prosody lacks ACME integration, requiring manual reload to avoid expired certificates
Date: Sat, 14 Aug 2021 08:14:00 +0000
Message-ID: <133904.c898863664@nixpkgs.nixlore.dev>
In-Reply-To: <133904@nixpkgs.nixlore.dev>
References: <133904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133904#issuecomment-898863664
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working around it for now with this in my `configuration.nix`:

```nix
let
  fqdn = "nh2.me";
in
{
  # Prosody lacks ACME integration, requiring manual reload to avoid expired certificates:
  # Add them manually.
  # TODO: Remove if https://github.com/NixOS/nixpkgs/issues/133904 is implemented.
  systemd.services.prosody.requires = [ "acme-finished-${fqdn}.target" ];
  systemd.services.prosody.after = [ "acme-finished-${fqdn}.target" ];
}
```
