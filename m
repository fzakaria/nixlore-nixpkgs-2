From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sudo update request.can't use FOLLOW and NOFOLLOW on security.sudo
Date: Tue, 14 Jul 2020 02:50:17 +0000
Message-ID: <93090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93090
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Hi! As I'm using NixOS, I want to edit symlinks of /etc/ssh/sshd_config directly with sudoedit.(I don't want to write private port on nix file.)
looks like it's editable using FOLLOW option on sudoers refering to http://sudo.usenix.org.uk/man/1.8.20/sudoers.man.html
(Just an example. I can use seperate file to configure ssh listed on gitignore and I will use but regardless of that it's nice if I can edit symlinks with sudoedit on NixOS.)

**To Reproduce**
Add this to configuration.nix
`security.sudo = { enable = true; extraRules = [ { groups = [ "wheel" ]; commands = [ "ALL" { options = [ "FOLLOW" ]; } ]; } ]; };`

**Additional context**
Maybe it can fix adding FOLLOW option here https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/sudo.nix
line 147
```
               options = mkOption {
                  type = with types; listOf (enum [ "NOPASSWD" "PASSWD" "NOEXEC" "EXEC" "SETENV" "NOSETENV" "LOG_INPUT" "NOLOG_INPUT" "LOG_OUTPUT" "NOLOG_OUTPUT" ]);
                  description = ''
                    Options for running the command. Refer to the <a href="https://www.sudo.ws/man/1.7.10/sudoers.man.html">sudo manual</a>.
                  '';
                  default = [];
                };
              };

            }));
          };
        };
      });
    };
```
Sorry if i'm something wrong as I'm new to NixOS and my English is not good.
I'm not sending as pull request because I'm not sure I am correct.

EDIT: Ok, looks like it is a feature implemented on some newer version. change title to update request.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93090
