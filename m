From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Sun, 04 Jun 2023 15:59:06 +0000
Message-ID: <208363.c1575620771@nixpkgs.nixlore.dev>
In-Reply-To: <208363@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#issuecomment-1575620771
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have tested this on my machine, the values for the login.defs config are kept the same as before. So the behavior should only change if the user changes the values.

I could add this NixOS test though, which only checks if the values are set correctly and the system is starting. What do you think?
```nix
import ./make-test-python.nix ({ pkgs, ... }:

{
  name = "login.defs";
  meta = with pkgs.lib.maintainers; {
    maintainers = [ georgesalkhouri ];
  };

  nodes.machine =
    { pkgs, ... }:
    {


      security.loginDefs.settings = {
        DEFAULT_HOME = "yes";
        ENCRYPT_METHOD = "SHA512";
        SYS_UID_MIN = 400;
        SYS_UID_MAX = 999;
        UID_MIN = 1000;
        UID_MAX = 29999;
        SYS_GID_MIN = 400;
        SYS_GID_MAX = 999;
        GID_MIN = 1000;
        GID_MAX = 29999;
        TTYGROUP = "tty";
        TTYPERM = "0620";
        UMASK = "077";
      };
      security.loginDefs.chfnRestrict = "frwh";

    };

  testScript = ''

      machine.wait_for_unit("multi-user.target")
      machine.wait_until_succeeds("pgrep -f 'agetty.*tty1'")

      with subtest("Check if security.loginDefs options are set correctly"):
          machine.succeed("grep -q 'DEFAULT_HOME yes' /etc/login.defs")
          machine.succeed("grep -q 'ENCRYPT_METHOD SHA512' /etc/login.defs")
          machine.succeed("grep -q 'SYS_UID_MIN 400' /etc/login.defs")
          machine.succeed("grep -q 'SYS_UID_MAX 999' /etc/login.defs")
          machine.succeed("grep -q 'UID_MIN 1000' /etc/login.defs")
          machine.succeed("grep -q 'UID_MAX 29999' /etc/login.defs")
          machine.succeed("grep -q 'SYS_GID_MIN 400' /etc/login.defs")
          machine.succeed("grep -q 'SYS_GID_MAX 999' /etc/login.defs")
          machine.succeed("grep -q 'GID_MIN 1000' /etc/login.defs")
          machine.succeed("grep -q 'GID_MAX 29999' /etc/login.defs")
          machine.succeed("grep -q 'TTYGROUP tty' /etc/login.defs")
          machine.succeed("grep -q 'TTYPERM 0620' /etc/login.defs")
          machine.succeed("grep -q 'UMASK 077' /etc/login.defs")
          machine.succeed("grep -q 'CHFN_RESTRICT frwh' /etc/login.defs")
  '';
})

```
