From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-server: 3.8.9 -> 3.9.1
Date: Mon, 02 Aug 2021 13:32:27 +0000
Message-ID: <132416.c891031022@nixpkgs.nixlore.dev>
In-Reply-To: <132416@nixpkgs.nixlore.dev>
References: <132416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132416#issuecomment-891031022
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing locally, I get this error:
```
machine # [   24.878486] rabbitmq-server[793]: 2021-08-02 13:24:19.644473+00:00 [info] <0.224.0> starting Ra system: coordination in directory: /var/lib/rabbitmq/mnesia/rabbit@machine/coordination/rabbit@machine
machine # [   24.883546] rabbitmq-server[793]: 2021-08-02 13:24:19.650333+00:00 [erro] <0.269.0> Failed to create Ra data directory at '/var/lib/rabbitmq/mnesia/rabbit@machine/coordination/rabbit@machine', file system operation error: enospc
machine # [   24.921967] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>   crasher:
machine # [   24.923496] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     initial call: supervisor:ra_system_sup/1
machine # [   24.926501] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     pid: <0.269.0>
machine # [   24.929435] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     registered_name: []
machine # [   24.932840] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     exception exit: {error,"Ra could not create its data directory. See the log for details."}
machine # [   24.938194] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>       in function  ra_system_sup:init/1 (src/ra_system_sup.erl, line 42)
machine # [   24.950649] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>       in call from supervisor:init/1 (supervisor.erl, line 330)
machine # [   24.958274] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>       in call from gen_server:init_it/2 (gen_server.erl, line 423)
machine # [   24.963844] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>       in call from gen_server:init_it/6 (gen_server.erl, line 390)
machine # [   24.970728] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     ancestors: [ra_systems_sup,ra_sup,<0.189.0>]
machine # [   24.974244] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     message_queue_len: 0
machine # [   24.977462] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     messages: []
machine # [   24.980304] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     links: [<0.194.0>]
machine # [   24.983537] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     dictionary: []
machine # [   24.985619] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     trap_exit: true
machine # [   24.987508] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     status: running
machine # [   24.989706] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     heap_size: 1598
machine # [   24.992597] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     stack_size: 29
machine # [   24.994446] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>     reductions: 3299
machine # [   24.996239] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>   neighbours:
machine # [   25.001043] rabbitmq-server[793]: 2021-08-02 13:24:19.650767+00:00 [erro] <0.269.0>
machine # [   25.004381] rabbitmq-server[793]: 2021-08-02 13:24:19.771451+00:00 [noti] <0.44.0> Application mnesia exited with reason: stopped
machine # [   25.006273] rabbitmq-server[793]: BOOT FAILED
machine # [   25.007135] rabbitmq-server[793]: 2021-08-02 13:24:19.771763+00:00 [erro] <0.224.0>
machine # [   25.008394] rabbitmq-server[793]: 2021-08-02 13:24:19.771763+00:00 [erro] <0.224.0> BOOT FAILED
machine # [   25.009717] rabbitmq-server[793]: 2021-08-02 13:24:19.771763+00:00 [erro] <0.224.0> ===========
machine # [   25.011099] rabbitmq-server[793]: 2021-08-02 13:24:19.771763+00:00 [erro] <0.224.0> Exception during startup:
machine # [   25.012549] rabbitmq-server[793]: 2021-08-02 13:24:19.771763+00:00 [erro] <0.224.0>
machine # [   25.013692] rabbitmq-server[793]: 2021-08-02 13:24:19.771763+00:00 [erro] <0.224.0> error:{badmatch,{error,{{error,"Ra could not create its data directory. See the log for details."},{child,undefined,coordination,{ra_system_sup,start_link,[#{data_dir => "/var/lib/rabbitmq/mnesia/rabbit@machine/coordination/rabbit@machine",name => coordination,names => #{closed_mem_tbls => ra_coordination_log_closed_mem_tables,directory => ra_coordination_directory,directory_rev => ra_coordination_directory_reverse,log_ets => ra_coordination_log_ets,log_meta => ra_coordination_log_meta,log_sup => ra_coordination_log_sup,open_mem_tbls => ra_coordination_log_open_mem_tables,segment_writer => ra_coordination_segment_writer,server_sup => ra_coordination_server_sup_sup,wal => ra_coordination_log_wal,wal_sup => ra_coordination_log_wal_sup},segment_max_entries => 4096,wal_compute_checksums => true,wal_data_dir => "/var/lib/rabbitmq/mnesia/rabbit@machine/coordination/rabbit@machine",wal_max_batch_size => 4096,wal_max_entries => undefined,wal_max_size_bytes => 64000000,wal_sync_method => datasync,wal_write_strategy => default}]},permanent,false,infinity,supervisor,[ra_system_sup]}}}}
```
Is `/var/` readonly in the test system?
