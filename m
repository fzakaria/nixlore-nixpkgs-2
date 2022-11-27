From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Sun, 27 Nov 2022 22:23:12 +0000
Message-ID: <202754.c1328354407@nixpkgs.nixlore.dev>
In-Reply-To: <202754@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#issuecomment-1328354407
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the debug logs (finally figured out how to get those with `EDENSCM_LOG`):

Debug logs
```
[nix-shell:~/dev/sapling2/eden/scm]$ EDENSCM_LOG=debug ./sl clone https://github.com/lf-/dotfiles
2022-11-27T22:21:23.300672Z DEBUG edenapi::builder: registered eagerepo::api::edenapi_from_config to ed
enapi Builder
2022-11-27T22:21:23.300972Z DEBUG identity: sniffing for repo root start=/Users/jade/dev/sapling2/eden/
scm
2022-11-27T22:21:23.301020Z  INFO configparser::hg: loading config repo_path=<none>
2022-11-27T22:21:23.301028Z DEBUG configparser::config: load  from path 'builtin.rc' (426 bytes)
2022-11-27T22:21:23.301065Z DEBUG configparser::config: load  from path 'merge-tools.rc' (5972 bytes)
2022-11-27T22:21:23.301196Z DEBUG configparser::config: load  from path '' (19077 bytes)
2022-11-27T22:21:23.301788Z DEBUG configparser::config: load /Users/jade/Library/Preferences/sapling/sa
pling.conf from path 'user' (397 bytes)
2022-11-27T22:21:23.301809Z  INFO Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: hgcommands::run: enter
2022-11-27T22:21:23.301826Z  INFO Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: command_info: version="1be0635ed4072091c1c13a2e6660bd185ee889d8"
2022-11-27T22:21:23.301860Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: progress_model::registry: main progress Registry initialized
2022-11-27T22:21:23.302054Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: progress_model::registry: registering IoTimeSeries HTTP
2022-11-27T22:21:23.302097Z DEBUG progress_model::time_series: start collecting samples for HTTP
2022-11-27T22:21:23.302142Z  INFO Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: clidispatch::dispatch: name="log:command-row" command="clone"
2022-11-27T22:21:23.302250Z  INFO Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:import edenscm: hgcommands::hgpython: enter
2022-11-27T22:21:23.302282Z  INFO Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:import edenscm: hgcommands::hgpython: exit
2022-11-27T22:21:23.303644Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: identity: sniffing for repo root start=/Users/jade/dev/sapling2/eden/s
cm
2022-11-27T22:21:23.311384Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: identity: sniffed repo dir id=sl path=/Users/jade/dev/sapling2/eden/sc
m/dotfiles
2022-11-27T22:21:23.311404Z  INFO Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::hg: loading config repo_path=/Users/jade/dev/sapling2/ed
en/scm/dotfiles
2022-11-27T22:21:23.311422Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: identity: sniffed repo dir id=sl path=/Users/jade/dev/sapling2/eden/sc
m/dotfiles
2022-11-27T22:21:23.311429Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load  from path 'builtin.rc' (426 bytes)
2022-11-27T22:21:23.311965Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load  from path 'merge-tools.rc' (5972 bytes)
2022-11-27T22:21:23.312134Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load  from path '' (19077 bytes)
2022-11-27T22:21:23.312637Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load /Users/jade/Library/Preferences/sapling/sap
ling.conf from path 'user' (397 bytes)
2022-11-27T22:21:23.312686Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load /Users/jade/dev/sapling2/eden/scm/dotfiles/
.sl/config from path 'repo' (76 bytes)
2022-11-27T22:21:23.312695Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load builtin:git.rc from path 'repo' (671 bytes)
2022-11-27T22:21:23.312783Z  WARN Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::hg: repo name: no remotefilelog.reponame
2022-11-27T22:21:23.312811Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::hg: repo name: "dotfiles" (from paths.default)
2022-11-27T22:21:23.312908Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::hg: repo name: written to reponame file
2022-11-27T22:21:23.313068Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Log::open{dir="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/met
alog/roots"}: indexedlog::log::open_options: enter
2022-11-27T22:21:23.313454Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Log::open{dir="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/met
alog/roots"}:Index::open{path="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/metalog/roots/index
2-reverse"}: indexedlog::index: enter
2022-11-27T22:21:23.313504Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Log::open{dir="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/met
alog/roots"}:Index::open{path="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/metalog/roots/index
2-reverse"}: indexedlog::index: exit
2022-11-27T22:21:23.313512Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Log::open{dir="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/met
alog/roots"}: indexedlog::log::open_options: exit
2022-11-27T22:21:23.313553Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Log::open{dir="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/met
alog/blobs"}: indexedlog::log::open_options: enter
2022-11-27T22:21:23.313840Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Log::open{dir="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/met
alog/blobs"}:Index::open{path="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/metalog/blobs/index
2-id"}: indexedlog::index: enter
2022-11-27T22:21:23.313882Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Log::open{dir="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/met
alog/blobs"}:Index::open{path="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/metalog/blobs/index
2-id"}: indexedlog::index: exit
2022-11-27T22:21:23.313888Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Log::open{dir="/Users/jade/dev/sapling2/eden/scm/dotfiles/.sl/store/met
alog/blobs"}: indexedlog::log::open_options: exit
2022-11-27T22:21:23.313910Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: metalog::metalog: opened with root 29e2dcfbb16f63bb0254df7585a15bb6fb5
e927d
2022-11-27T22:21:23.313971Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: enter
2022-11-27T22:21:23.313976Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: exit
2022-11-27T22:21:23.314043Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::insert{data_len=0 id="da39a3ee5e6b4b0d3255bfef95601890afd80709"
}: zstore::zstore: enter
2022-11-27T22:21:23.314105Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::insert{data_len=0 id="da39a3ee5e6b4b0d3255bfef95601890afd80709"
}: zstore::zstore: exit
2022-11-27T22:21:23.314113Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: enter
2022-11-27T22:21:23.314155Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: exit
2022-11-27T22:21:23.314219Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: enter
2022-11-27T22:21:23.314226Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: exit
2022-11-27T22:21:23.314277Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: enter
2022-11-27T22:21:23.314329Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: exit
2022-11-27T22:21:23.314336Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: enter
2022-11-27T22:21:23.314396Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: exit
2022-11-27T22:21:23.314458Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: enter
2022-11-27T22:21:23.314461Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="da39a3ee5e6b4b0d3255bfef95601890afd80709"}: zstore
::zstore: exit
2022-11-27T22:21:23.314521Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="b44ab5e55e546c80fa8b9cf553f2e989eedb3be6"}: zstore
::zstore: enter
2022-11-27T22:21:23.314584Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="b44ab5e55e546c80fa8b9cf553f2e989eedb3be6"}: zstore
::zstore: exit
2022-11-27T22:21:23.314592Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::insert{data_len=60 id="b44ab5e55e546c80fa8b9cf553f2e989eedb3be6
"}: zstore::zstore: enter
2022-11-27T22:21:23.314677Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::insert{data_len=60 id="b44ab5e55e546c80fa8b9cf553f2e989eedb3be6
"}: zstore::zstore: exit
2022-11-27T22:21:23.314757Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: metalog::metalog: commit (locked, detached = false)
2022-11-27T22:21:23.314819Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="e0c47396402d4bbc0eb4f8672ada4951ebc09dc6"}: zstore
::zstore: enter
2022-11-27T22:21:23.314824Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::contains{id="e0c47396402d4bbc0eb4f8672ada4951ebc09dc6"}: zstore
::zstore: exit
2022-11-27T22:21:23.314847Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::insert{data_len=224 id="e0c47396402d4bbc0eb4f8672ada4951ebc09dc
6"}: zstore::zstore: enter
2022-11-27T22:21:23.314920Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::insert{data_len=224 id="e0c47396402d4bbc0eb4f8672ada4951ebc09dc
6"}: zstore::zstore: exit
2022-11-27T22:21:23.314926Z  INFO Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::flush: zstore::zstore: enter
2022-11-27T22:21:23.314965Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::flush:Log::sync{dirty_bytes=388}: indexedlog::log: enter
2022-11-27T22:21:23.315298Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::flush:Log::sync{dirty_bytes=388}: indexedlog::log: exit
2022-11-27T22:21:23.315308Z  INFO Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Zstore::flush: zstore::zstore: exit
2022-11-27T22:21:23.315329Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Log::sync{dirty_bytes=26}: indexedlog::log: enter
2022-11-27T22:21:23.315521Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}:Log::sync{dirty_bytes=26}: indexedlog::log: exit
2022-11-27T22:21:23.315551Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: metalog::metalog: committed 29e2dcfbb16f63bb0254df7585a15bb6fb5e927d =
> e0c47396402d4bbc0eb4f8672ada4951ebc09dc6
2022-11-27T22:21:23.315679Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: identity: sniffed repo dir id=sl path=/Users/jade/dev/sapling2/eden/sc
m/dotfiles
2022-11-27T22:21:23.316020Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: config: reloading config: hgrc /Users/jade/dev/sapling2/eden/scm/dotfi
les/.sl/config not in ['/Users/jade/Library/Preferences/sapling/sapling.conf']
2022-11-27T22:21:23.316038Z  INFO Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::hg: loading config repo_path=/Users/jade/dev/sapling2/ed
en/scm/dotfiles
2022-11-27T22:21:23.316049Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: identity: sniffed repo dir id=sl path=/Users/jade/dev/sapling2/eden/sc
m/dotfiles
2022-11-27T22:21:23.316093Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load  from path 'builtin.rc' (426 bytes)
2022-11-27T22:21:23.316124Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load  from path 'merge-tools.rc' (5972 bytes)
2022-11-27T22:21:23.316312Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load  from path '' (19077 bytes)
2022-11-27T22:21:23.316916Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load /Users/jade/Library/Preferences/sapling/sap
ling.conf from path 'user' (397 bytes)
2022-11-27T22:21:23.317014Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load /Users/jade/dev/sapling2/eden/scm/dotfiles/
.sl/config from path 'repo' (76 bytes)
2022-11-27T22:21:23.317025Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::config: load builtin:git.rc from path 'repo' (671 bytes)
2022-11-27T22:21:23.317091Z  WARN Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::hg: repo name: no remotefilelog.reponame
2022-11-27T22:21:23.317103Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: configparser::hg: repo name: "dotfiles" (from paths.default)
2022-11-27T22:21:23.317242Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: identity: sniffed repo dir id=sl path=/Users/jade/dev/sapling2/eden/sc
m/dotfiles
2022-11-27T22:21:23.320101Z  WARN Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: termstyle::effects: unknown style effect effect="ui.debug"
2022-11-27T22:21:23.320117Z  WARN Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: termstyle::effects: couldn't apply style spec spec="ui.debug"
watchman sockpath is set as /opt/facebook/watchman/var/run/watchman/jade-state/sock
2022-11-27T22:21:23.320215Z DEBUG Run Command{pid=47545 uid=501 nice=0 args="[\"/Users/jade/dev/sapling
2/eden/scm/sl\",\"clone\",\"https://github.com/lf-/dotfiles\"]" parent_pids="[91249,1]" parent_names="[
\"/Users/jade/dev/sapling2/eden/scm/sl\",\"/sbin/launchd\"]" version="1be0635ed4072091c1c13a2e6660bd185
ee889d8" exit_code=0 max_rss=0}: edenscm::ext::extlib::watchmanclient: watchman sockpath is set as /opt
/facebook/watchman/var/run/watchman/jade-state/sock

```
