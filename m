From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify RFC42 settings declarations using circular programs
Date: Tue, 25 Jan 2022 00:18:30 +0000
Message-ID: <144216.c1020681051@nixpkgs.nixlore.dev>
In-Reply-To: <144216@nixpkgs.nixlore.dev>
References: <144216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144216#issuecomment-1020681051
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another proposal:
```nix
let
  settingsFormat = pkgs.formats.json {};
in
  {
    imports=[(mkModuleFiles settingsFormat ["services" "foo" "settings"] "bla.json" config.services.foo.enable)];
}
```
