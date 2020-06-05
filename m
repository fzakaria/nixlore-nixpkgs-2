From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sogo: Add support for SMTP-STARTTLS/SMTP-SSL
Date: Fri, 05 Jun 2020 17:30:14 +0000
Message-ID: <89390.c639652543@nixpkgs.nixlore.dev>
In-Reply-To: <89390@nixpkgs.nixlore.dev>
References: <89390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89390#issuecomment-639652543
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herrwiese This is our STARTTLS SMTP stunnel config:
```nix
{
  services.stunnel = {
    enable = true;

    clients.smtp = {
      accept = "127.0.0.1:587";
      connect = "smtp.example.com:587";
    };
  };

  environment.etc."stunnel.cfg".text = ''
    protocol = smtp
    CAfile = /etc/ssl/certs/ca-certificates.crt
  '';
```
