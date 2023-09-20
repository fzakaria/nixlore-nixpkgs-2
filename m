From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.4.4 -> 2.0.0
Date: Wed, 20 Sep 2023 11:31:23 +0000
Message-ID: <253687.c1727542625@nixpkgs.nixlore.dev>
In-Reply-To: <253687@nixpkgs.nixlore.dev>
References: <253687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253687#issuecomment-1727542625
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~It now crashes for me on launch with:~
```
Sep 20 14:18:08 manwe systemd[1]: Started Simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics.
Sep 20 14:18:10 manwe plausible-start[61825]: Loading plausible..
Sep 20 14:18:10 manwe plausible-start[61825]: Starting dependencies..
Sep 20 14:18:11 manwe plausible-start[61825]: Starting repos..
Sep 20 14:18:11 manwe plausible-start[61825]: create Plausible.Repo database if it doesn't exist
Sep 20 14:18:11 manwe plausible-start[61825]: create Plausible.IngestRepo database if it doesn't exist
Sep 20 14:18:11 manwe plausible-start[61825]: Creation of Db successful!
Sep 20 14:18:14 manwe plausible-start[62049]: Loading plausible..
Sep 20 14:18:14 manwe plausible-start[62049]: Starting dependencies..
Sep 20 14:18:14 manwe plausible-start[62049]: Starting repos..
Sep 20 14:18:14 manwe plausible-start[62049]: Running migrations for Elixir.Plausible.Repo
Sep 20 14:18:14 manwe plausible-start[62049]: Running migrations for Elixir.Plausible.IngestRepo
Sep 20 14:18:15 manwe plausible-start[62049]: Migrations successful!
Sep 20 14:18:15 manwe plausible-start[62325]: Loading plausible..
Sep 20 14:18:15 manwe plausible-start[62325]: Starting dependencies..
Sep 20 14:18:16 manwe plausible-start[62325]: Starting repos..
Sep 20 14:18:22 manwe plausible-start[61809]: 14:18:22.234 [error] [locus] [geolocation] database failed to load (:filesystem): :not_found
Sep 20 14:18:23 manwe plausible-start[61809]: 14:18:23.235 [error] [locus] [geolocation] database failed to load (:filesystem): :not_found
Sep 20 14:18:25 manwe plausible-start[61809]: 14:18:25.236 [error] [locus] [geolocation] database failed to load (:filesystem): :not_found
Sep 20 14:18:29 manwe plausible-start[61809]: 14:18:29.237 [error] [locus] [geolocation] database failed to load (:filesystem): :not_found
Sep 20 14:18:37 manwe plausible-start[61809]: 14:18:37.238 [error] [locus] [geolocation] database failed to load (:filesystem): :not_found
Sep 20 14:18:53 manwe plausible-start[61809]: {"Kernel pid terminated",application_controller,"{application_start_failure,plausible,{bad_return,{{'Elixir.Plausible.Application',start,[normal,[]]},{'EXIT',{{badmatch,{error,{timeout,[not_found,not_found,not_found,not_found,not_found]}}},[{'Elixir.Plausible.Geo',load_db,1,[{file,\"lib/plausible/geo.ex\"},{line,55}]},{'Elixir.Plausible.Application',setup_geolocation,0,[{file,\"lib/plausible/application.ex\"},{line,134}]},{'Elixir.Plausible.Application',start,2,[{file,\"lib/plausible/application.ex\"},{line,41}]},{application_master,start_it_old,4,[{file,\"application_master.erl\"},{line,293}]}]}}}}}"}
Sep 20 14:18:53 manwe plausible-start[61809]: Kernel pid terminated (application_controller) ({application_start_failure,plausible,{bad_return,{{'Elixir.Plausible.Application',start,[normal,[]]},{'EXIT',{{badmatch,{error,{timeout,[not_found,not_found,not_found,not_found,not_found]}}},[{'Elixir.Plausible.Geo',load_db,1,[{file,"lib/plausible/geo.ex"},{line,55}]},{'Elixir.Plausible.Application',setup_geolocation,0,[{file,"lib/plausible/application.ex"},{line,134}]},{'Elixir.Plausible.Application',start,2,[{file,"lib/plausible/application.ex"},{line,41}]},{application_master,start_it_old,4,[{file,"application_master.erl"},{line,293}]}]}}}}})
Sep 20 14:18:53 manwe plausible-start[61809]:
Sep 20 14:18:54 manwe plausible-start[61809]: Crash dump is being written to: erl_crash.dump...done
Sep 20 14:18:54 manwe systemd[1]: plausible.service: Main process exited, code=exited, status=1/FAILURE
Sep 20 14:18:54 manwe systemd[1]: plausible.service: Failed with result 'exit-code'.
Sep 20 14:18:54 manwe systemd[1]: plausible.service: Consumed 13.873s CPU time, received 8.6K IP traffic, sent 5.8K IP traffic.
```
~Not exactly sure what's going on here.~

Never mind, I forgot to override the module with this PR :)
