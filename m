From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.1.2 -> 14.2.1
Date: Fri, 03 Sep 2021 08:40:27 +0000
Message-ID: <135811.c912367477@nixpkgs.nixlore.dev>
In-Reply-To: <135811@nixpkgs.nixlore.dev>
References: <135811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135811#issuecomment-912367477
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's something wrong with 14.2.x:

![screenshot1](https://user-images.githubusercontent.com/86169957/131972722-18206b26-d4d0-4a13-9975-3e39cb7329d7.png)

```
Sep 03 08:38:16 nixos gitaly[964]: time="2021-09-03T08:38:16Z" level=error msg="finished streaming call with code Unknown" branch_name="[109 97 115 116 101 114]" command.count=4 command.inblock=0 command.majflt=0 command.maxrss=40516 command.minflt=594 command.oublock=0 command.real_time_ms=11 command.system_time_ms=9 command.user_time_ms=0 correlation_id=01FENCXYNVWZWHHWJMTRVT9Q10 error="commit: GitCommand: start [/nix/store/vrz93bnflsblfkq637d56fwd3zjhwbvw-gitaly-14.2.1/bin/gitaly-git2go- commit]: fork/exec /nix/store/vrz93bnflsblfkq637d56fwd3zjhwbvw-gitaly-14.2.1/bin/gitaly-git2go-: no such file or directory" force=false grpc.code=Unknown grpc.meta.auth_version=v2 grpc.meta.client_name=gitlab-web grpc.meta.deadline_type=regular grpc.meta.method_type=client_stream grpc.method=UserCommitFiles grpc.request.deadline="2021-09-03T08:39:11.049Z" grpc.request.fullMethod=/gitaly.OperationService/UserCommitFiles grpc.service=gitaly.OperationService grpc.start_time="2021-09-03T08:38:16.749Z" grpc.time_ms=83.756 peer.address=@ pid=964 remote_ip=127.0.0.1 repository_relative_path=@hashed/d4/73/d4735e3a265e16eee03f59718b9b5d03019c07d8b6c51f90da3a666eec13ab35.git repository_storage=default span.kind=server start_branch_name="[109 97 115 116 101 114]" start_repository_relative_path=@hashed/d4/73/d4735e3a265e16eee03f59718b9b5d03019c07d8b6c51f90da3a666eec13ab35.git start_repository_storage=default start_sha= system=grpc username=root
```

![screenshot1](https://user-images.githubusercontent.com/86169957/131976387-1e9be843-169e-4455-b772-70a5adfc3219.png)


```
Sep 03 08:34:34 nixos puma[2075]: I, [2021-09-03T08:34:34.041274 #2075]  INFO -- : Completed 500 Internal Server Error in 739ms (ActiveRecord: 100.9ms | Elasticsearch: 0.0ms | Allocations: 45149)
Sep 03 08:34:34 nixos puma[2075]: F, [2021-09-03T08:34:34.051437 #2075] FATAL -- :
Sep 03 08:34:34 nixos puma[2075]: GRPC::Internal (13:13:GitCommand: start [/nix/store/vrz93bnflsblfkq637d56fwd3zjhwbvw-gitaly-14.2.1/bin/gitaly-git2go- conflicts -request eyJyZXBvc2l0b3J5IjoiL3Zhci9naXRsYWIvc3RhdGUvcmVwb3NpdG9yaWVzL0BoYXNoZWQvZDQvNzMvZDQ3MzVlM2EyNjVlMTZlZWUwM2Y1OTcxOGI5YjVkMDMwMTljMDdkOGI2YzUxZjkwZGEzYTY2NmVlYzEzYWIzNS5naXQiLCJvdXJzIjoiZGI3YzhhZDRiOGU5MzE2NGRkODBmZTlkZmQ1YzE3MzkzMjBjMzRiNiIsInRoZWlycyI6IjAxM2MzMzA5M2YxOTBhMDllNzY4NWRlMGJkNjdmMDBkMzllZjZlOWIifQ==]: fork/exec /nix/store/vrz93bnflsblfkq637d56fwd3zjhwbvw-gitaly-14.2.1/bin/gitaly-git2go-: no such file or directory. debug_error_string:{"created":"@1630658074.002399648","description":"Error received from peer unix:/var/gitlab/state/tmp/sockets/gitaly.socket","file":"src/core/lib/surface/call.cc","file_line":1066,"grpc_message":"GitCommand: start [/nix/store/vrz93bnflsblfkq637d56fwd3zjhwbvw-gitaly-14.2.1/bin/gitaly-git2go- conflicts -request eyJyZXBvc2l0b3J5IjoiL3Zhci9naXRsYWIvc3RhdGUvcmVwb3NpdG9yaWVzL0BoYXNoZWQvZDQvNzMvZDQ3MzVlM2EyNjVlMTZlZWUwM2Y1OTcxOGI5YjVkMDMwMTljMDdkOGI2YzUxZjkwZGEzYTY2NmVlYzEzYWIzNS5naXQiLCJvdXJzIjoiZGI3YzhhZDRiOGU5MzE2NGRkODBmZTlkZmQ1YzE3MzkzMjBjMzRiNiIsInRoZWlycyI6IjAxM2MzMzA5M2YxOTBhMDllNzY4NWRlMGJkNjdmMDBkMzllZjZlOWIifQ==]: fork/exec /nix/store/vrz93bnflsblfkq637d56fwd3zjhwbvw-gitaly-14.2.1/bin/gitaly-git2go-: no such file or directory","grpc_status":13}):
```

Unless someone can figure it out, I would suggest we revert to 14.1.x and package 14.1.4 instead.
