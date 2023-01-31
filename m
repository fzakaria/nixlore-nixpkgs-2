From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apparmor tools are broken (aa-genprof, aa-logprof, ...)
Date: Tue, 31 Jan 2023 20:05:25 +0000
Message-ID: <169056.c1410991859@nixpkgs.nixlore.dev>
In-Reply-To: <169056@nixpkgs.nixlore.dev>
References: <169056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169056#issuecomment-1410991859
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: set `PYTHONPATH = "${pkgs.apparmor-utils}/lib/python3.10/site-packages:${pkgs.libapparmor.python}/lib/python3.10/site-packages";` (e.g. in shell.nix)

Doesn't make aa-genprof actually work though, but at least it starts:

    ERROR: Can't find system log "/var/log/syslog". Please check permissions.

EDIT: I rigged up syslog and apparently auditd is needed too according to the Arch wiki but aa-genprof doesn't actually seem to find what it's looking for.

    {  
      security.auditd.enable = true;
      services.syslogd.enable = true;
      services.syslogd.extraConfig = ''
        *.*  -/var/log/syslog
      '';
      services.journald.forwardToSyslog = true;
    }
