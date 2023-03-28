From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pleroma 2.5.1 crashes at startup
Date: Tue, 28 Mar 2023 07:35:36 +0000
Message-ID: <223518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223518
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I upgraded Pleroma to 2.5.1, but it stopped working after the update. It crashes at startup with this `reason: {on_load_function_failed,crypt, {error,{load,"Library load-call unsuccessful (1)."}}}`. This might have to to do with the fact that I'm installing pleroma from unstable, from NixOS 22.11.

### Steps To Reproduce
Steps to reproduce the behavior:
1. This is my pleroma config:
```nix
let
  unstable = import
    (builtins.fetchTarball https://github.com/nixos/nixpkgs/tarball/nixos-unstable)
    # reuse the current configuration
    { config = config.nixpkgs.config; };
in
pleroma = {
  enable = true;
  secretConfigFile = "/var/lib/pleroma/secrets.exs";
  package = unstable.pleroma;
  configs = [ "omitted" ];
}
```
2. Start pleroma
3. Crash

### Expected behavior

### Screenshots
```
Starting Pleroma social network...
22:44:44.553 [info] Migrations already up
Started Pleroma social network.
=SUPERVISOR REPORT==== 27-Mar-2023::22:44:49.581114 ===
    supervisor: {local,kernel_sup}
    errorContext: start_error
    reason: {on_load_function_failed,crypt,
                {error,{load,"Library load-call unsuccessful (1)."}}}
    offender: [{pid,undefined},
               {id,kernel_safe_sup},
               {mfargs,{supervisor,start_link,
                                   [{local,kernel_safe_sup},kernel,safe]}},
               {restart_type,permanent},
               {significant,false},
               {shutdown,infinity},
               {child_type,supervisor}]

=CRASH REPORT==== 27-Mar-2023::22:44:49.584357 ===
  crasher:
    initial call: supervisor:kernel/1
    pid: <0.3549.0>
    registered_name: []
    exception exit: {on_load_function_failed,crypt,
                        {error,{load,"Library load-call unsuccessful (1)."}}}
      in function  init:run_on_load_handlers/0
      in call from kernel:init/1 (kernel.erl, line 196)
      in call from supervisor:init/1 (supervisor.erl, line 330)
      in call from gen_server:init_it/2 (gen_server.erl, line 851)
      in call from gen_server:init_it/6 (gen_server.erl, line 814)
    ancestors: [kernel_sup,<0.3522.0>]
    message_queue_len: 0
    messages: []
    links: [<0.3524.0>]
    dictionary: []
    trap_exit: true
    status: running
    heap_size: 376
    stack_size: 28
    reductions: 199
  neighbours:

=CRASH REPORT==== 27-Mar-2023::22:44:50.587986 ===
  crasher:
    initial call: application_master:init/4
    pid: <0.3521.0>
    registered_name: []
    exception exit: {{shutdown,
                      {failed_to_start_child,kernel_safe_sup,
                       {on_load_function_failed,crypt,
                        {error,
                         {load,"Library load-call unsuccessful (1)."}}}}},
                     {kernel,start,[normal,[]]}}
      in function  application_master:init/4 (application_master.erl, line 142)
    ancestors: [<0.3520.0>]
    message_queue_len: 1
    messages: [{'EXIT',<0.3522.0>,normal}]
    links: [<0.3520.0>,<0.3519.0>]
    dictionary: []
    trap_exit: true
    status: running
    heap_size: 610
    stack_size: 28
    reductions: 166
  neighbours:

=INFO REPORT==== 27-Mar-2023::22:44:50.592733 ===
    application: kernel
    exited: {{shutdown,
                 {failed_to_start_child,kernel_safe_sup,
                     {on_load_function_failed,crypt,
                         {error,
                             {load,"Library load-call unsuccessful (1)."}}}}},
             {kernel,start,[normal,[]]}}
    type: permanent

{"Kernel pid terminated",application_controller,"{application_start_failure,kernel,{{shutdown,{failed_to_start_child,kernel_safe_su>
Kernel pid terminated (application_controller) ({application_start_failure,kernel,{{shutdown,{failed_to_start_child,kernel_safe_sup>

Crash dump is being written to: erl_crash.dump...done
pleroma.service: Main process exited, code=exited, status=1/FAILURE
pleroma.service: Failed with result 'exit-code'.
pleroma.service: Consumed 10.715s CPU time, received 564B IP traffic, sent 564B IP traffic.
```
### Notify maintainers

@NinjaTrappeur @petabyteboy @yu-re-ka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.103-hardened1, NixOS, 22.11 (Raccoon), 22.11.3339.da26ae9f6ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223518
