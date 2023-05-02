From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opensnitch Rules
Date: Tue, 02 May 2023 14:30:15 +0000
Message-ID: <223913.c1531585101@nixpkgs.nixlore.dev>
In-Reply-To: <223913@nixpkgs.nixlore.dev>
References: <223913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223913#issuecomment-1531585101
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried configuring like this? Took it from here but don't know how it works https://github.com/evilsocket/opensnitch/wiki/Rules
```
services.opensnitch = {
  enable = true;
  rules = {
    systemd-timesyncd = {
      name = "systemd-timesyncd";
      enabled = true;
      action = "allow";
      duration = "always";
      operator = {
        type = "list";
        operand = "list";
        data = "[{\"type\": \"simple\", \"operand\": \"dest.ip\", \"data\": \"1.1.0.1\"}, {\"type\": \"simple\", \"operand\": \"dest.port\", \"data\": \"23\"}, {\"type\": \"simple\", \"operand\": \"user.id\", \"data\": \"1000\"}, {\"type\": \"simple\", \"operand\": \"process.path\", \"data\": \"/usr/bin/telnet.netkit\"}]";
        list = [
          {
            type = "simple";
            operand = "dest.ip";
            sensitive = false;
            data = "1.1.0.1";
            list = null;
          }
        ];
      };
    };
  };
};
```
At which point does it fail?
