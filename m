From: "LennyPenny" <LennyPenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rclone: fusermount not in PATH
Date: Thu, 10 Feb 2022 20:32:36 +0000
Message-ID: <96928.c1035477170@nixpkgs.nixlore.dev>
In-Reply-To: <96928@nixpkgs.nixlore.dev>
References: <96928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96928#issuecomment-1035477170
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround for now from https://discourse.nixos.org/t/fusermount-systemd-service-in-home-manager/5157/3: 

when running rclone as a systemd service, add this to its config: 
`Environment = [ "PATH=/run/wrappers/bin/:$PATH" ];`
