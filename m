From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: switch to python3
Date: Sat, 23 Apr 2022 13:04:34 +0000
Message-ID: <169684.c1107468658@nixpkgs.nixlore.dev>
In-Reply-To: <169684@nixpkgs.nixlore.dev>
References: <169684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169684#issuecomment-1107468658
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `make --trace`, I get the following command as the source of the crash.
```
erl +A1 -noinput -boot no_dot_erlang  -pz /private/tmp/nix-build-rabbitmq-server-3.9.14.drv-0/rabbitmq-server-3.9.14/.erlang.mk/rebar/ebin -eval "  In = \"deps/.hex/cache.erl\",  Out = \"deps/.hex/cache.ets\",  {ok, [Props, Entries]} = file:consult(In),  Name = proplists:get_value(name, Props),  Type = proplists:get_value(type, Props),  Access = proplists:get_value(protection, Props),  NamedTable = proplists:get_bool(named_table, Props),  Keypos = proplists:get_value(keypos, Props),  Heir = proplists:get_value(heir, Props),  ReadConc = proplists:get_bool(read_concurrency, Props),  WriteConc = proplists:get_bool(write_concurrency, Props),  Compressed = proplists:get_bool(compressed, Props),  Options0 = [    Type,    Access,    {keypos, Keypos},    {heir, Heir},    {read_concurrency, ReadConc},    {write_concurrency, WriteConc}],  Options1 = case NamedTable of    true  -> [named_table | Options0];    false -> Options0  end,  Options2 = case Compressed of    true  -> [compressed | Options0];    false -> Options0  end,  Tab = ets:new(Name, Options2),  [true = ets:insert(Tab, Entry) || Entry <- Entries],  ok = ets:tab2file(Tab, Out),  init:stop()."
```
