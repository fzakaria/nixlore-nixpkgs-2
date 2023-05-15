From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixRelease: add flag for stripping debug from BEAM files
Date: Mon, 15 May 2023 22:46:05 +0000
Message-ID: <191237.c1548714591@nixpkgs.nixlore.dev>
In-Reply-To: <191237@nixpkgs.nixlore.dev>
References: <191237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191237#issuecomment-1548714591
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change turned out to be the culprit of a bug I've been hunting for half a year now: https://framagit.org/framasoft/mobilizon/-/issues/1169

Unfortunately it created extremely cryptic error messages, so that I only by accident discovered the relation to this flag. (I considered bisecting, but never went through with it). For future search engine users this is an excerpt from the log:

```
vm-test-run-mobilizon> server # [   63.635929] systemd[1]: Started Mobilizon federated organization and mobilization platform.
vm-test-run-mobilizon> server # [   63.646999] systemd[1]: Reached target Multi-User System.
vm-test-run-mobilizon> server # [   63.653068] systemd[1]: Startup finished in 5.509s (kernel) + 58.140s (userspace) = 1min 3.649s.
vm-test-run-mobilizon> (finished: waiting for unit mobilizon.service, in 65.16 seconds)
vm-test-run-mobilizon> server: waiting for TCP port 41395
vm-test-run-mobilizon> server # [   73.266810] mobilizon[1324]: 18:09:16.359 [info] No tzdata release files found in custom data dir. Copying release file from tzdata priv dir.
vm-test-run-mobilizon> server # [   73.575061] mobilizon[1324]: 18:09:16.667 [info] Source for database :city not found: "/var/lib/mobilizon/geo/GeoLite2-City.mmdb"
vm-test-run-mobilizon> server # [   73.917622] mobilizon[1324]: 18:09:17.005 [info] Running Mobilizon.Web.Endpoint with cowboy 2.9.0 at ::1:41395 (http)
vm-test-run-mobilizon> server # [   73.965820] mobilizon[1324]: 18:09:17.058 [info] Access Mobilizon.Web.Endpoint at https://acme.test
vm-test-run-mobilizon> server # [   74.012525] mobilizon[1324]: 18:09:17.103 [notice] Application mobilizon exited: Mobilizon.start(:normal, []) returned an error: shutdown: failed to start child: :cache_ics
vm-test-run-mobilizon> server # [   74.015675] mobilizon[1324]:     ** (EXIT) :invalid_hook
vm-test-run-mobilizon> server # [   75.579636] mobilizon[1324]: {"Kernel pid terminated",application_controller,"{application_start_failure,mobilizon,{{shutdown,{failed_to_start_child,cache_ics,invalid_hook}},{'Elixir.Mobilizon',start,[normal,[]]}}}"}
vm-test-run-mobilizon> server # [   75.589993] mobilizon[1324]: Kernel pid terminated (application_controller) ({application_start_failure,mobilizon,{{shutdown,{failed_to_start_child,cache_ics,invalid_hook}},{'Elixir.Mobilizon',start,[normal,[]]}}})
vm-test-run-mobilizon> server # [   75.599801] mobilizon[1324]:
vm-test-run-mobilizon> server # [   75.610997] mobilizon[1324]: Crash dump is being written to: erl_crash.dump...
vm-test-run-mobilizon> server # [   75.632736] systemd[1]: mobilizon.service: Main process exited, code=exited, status=1/FAILURE
vm-test-run-mobilizon> server # [   75.641682] systemd[1]: mobilizon.service: Failed with result 'exit-code'.
vm-test-run-mobilizon> server # [   75.646329] systemd[1]: mobilizon.service: Consumed 32.703s CPU time, no IO, received 566B IP traffic, sent 566B IP traffic.
vm-test-run-mobilizon> server # [   75.899413] systemd[1]: mobilizon.service: Scheduled restart job, restart counter is at 1.
vm-test-run-mobilizon> server # [   75.902414] systemd[1]: Stopped Mobilizon federated organization and mobilization platform.
vm-test-run-mobilizon> server # [   75.909915] systemd[1]: mobilizon.service: Consumed 32.703s CPU time, no IO, received 566B IP traffic, sent 566B IP traffic.

```

For once I think it would make sense default this to false, due to the hard to understand errors it can produce and as it also caused a similar problem in Pleroma and (apparently) Plausible.

In terms of avoiding this kind of situation in the future, the integration test of Pleroma would have indicated breakage.
