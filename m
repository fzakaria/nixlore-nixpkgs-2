From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission: transmission-remote --move gives "Read-only file system" error
Date: Tue, 23 Aug 2022 21:38:05 +0000
Message-ID: <188059.c1224912979@nixpkgs.nixlore.dev>
In-Reply-To: <188059@nixpkgs.nixlore.dev>
References: <188059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188059#issuecomment-1224912979
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it's due to the use of `ProtectSystem`, `ProtectHome`, etc. options (see `systemd.exec(3)`).
You can allow a directory with something like this
```
{
  # Give transmission access to the some directory
  systemd.services.transmission.serviceConfig.BindPaths =
    [ "/path/to/some/directory" ];
}
```
