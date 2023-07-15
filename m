From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atuin requires postgresql 14
Date: Sat, 15 Jul 2023 13:38:54 +0000
Message-ID: <243647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243647
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `atuin` module currently fails to start as it uses the default postgresql version - 11 - while atuin requires 14.

Related upstream issue: https://github.com/ellie/atuin/issues/1031

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable the atuin server

### Expected behavior
Atuin should start

### Additional context
The logs for where my instance chokes:
```
[609897.412467] postgres[272]: [272] ERROR:  syntax error at or near "trigger" at character 766
[609897.412561] postgres[272]: [272] STATEMENT:  -- We do not need to run the trigger on deletes, as the only time we are deleting history is when the user
[609897.412630] postgres[272]:  -- has already been deleted
[609897.412666] postgres[272]:  -- This actually slows down deleting all the history a good bit!
[609897.412702] postgres[272]:
[609897.412940] postgres[272]:  create or replace function user_history_count()
[609897.412981] postgres[272]:  returns trigger as
[609897.413023] postgres[272]:  $func$
[609897.413056] postgres[272]:  begin
[609897.413087] postgres[272]:          if (TG_OP='INSERT') then
[609897.413146] postgres[272]:                  update total_history_count_user set total = total + 1 where user_id = new.user_id;
[609897.413183] postgres[272]:
[609897.413212] postgres[272]:                  if not found then
[609897.413248] postgres[272]:                          insert into total_history_count_user(user_id, total)
[609897.413287] postgres[272]:                          values (
[609897.413325] postgres[272]:                                  new.user_id,
[609897.413362] postgres[272]:                                  (select count(1) from history where user_id = new.user_id)
[609897.413401] postgres[272]:                          );
[609897.413437] postgres[272]:                  end if;
[609897.413472] postgres[272]:          end if;
[609897.413508] postgres[272]:
[609897.413537] postgres[272]:          return NEW; -- this is actually ignored for an after trigger, but oh well
[609897.413570] postgres[272]:  end;
[609897.413602] postgres[272]:  $func$
[609897.413635] postgres[272]:  language plpgsql volatile -- pldfplplpflh
[609897.413667] postgres[272]:  cost 100; -- default value
[609897.413699] postgres[272]:
[609897.413811] postgres[272]:  create or replace trigger tg_user_history_count
[609897.413851] postgres[272]:          after insert on history
[609897.413884] postgres[272]:          for each row
[609897.413918] postgres[272]:          execute procedure user_history_count();
[609897.413954] postgres[272]:
[609897.414736] postgres[272]: [272] LOG:  could not send data to client: Broken pipe
[609897.415643] atuin[267]: Error: failed to connect to db: postgresql:///atuin
[609897.415916] atuin[267]: Caused by:
[609897.415962] atuin[267]:    0: while executing migrations: error returned from database: syntax error at or near "trigger"
[609897.415994] atuin[267]:    1: while executing migrations: error returned from database: syntax error at or near "trigger"
[609897.416065] atuin[267]:    2: error returned from database: syntax error at or near "trigger"
[609897.416390] atuin[267]:    3: syntax error at or near "trigger"
[609897.416436] atuin[267]: Location:
[609897.416484] atuin[267]:     /build/source/atuin-server/src/lib.rs:25:10
[609897.418149] postgres[272]: [272] FATAL:  connection to client lost
[609897.421973] systemd[1]: atuin.service: Main process exited, code=exited, status=1/FAILURE
[609897.422110] systemd[1]: atuin.service: Failed with result 'exit-code'.                                                                                                                                                                                     
```
### Notify maintainers

@0x4A6F @devusb

### Metadata
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.20230704.62fed67`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243647
