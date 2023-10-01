From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: or-tools
Date: Sun, 01 Oct 2023 16:30:34 +0000
Message-ID: <256266.c1742131814@nixpkgs.nixlore.dev>
In-Reply-To: <256266@nixpkgs.nixlore.dev>
References: <256266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256266#issuecomment-1742131814
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still fails to cross-compile. It seems to be using the wrong Abseil version (a version that includes https://github.com/abseil/abseil-cpp/commit/6acb60c161f1203e6eca929b87f2041da7714bfe):
```
/build/source/ortools/base/logging.cc:1272:30: error: expected initializer before 'EXCLUSIVE_LOCKS_REQUIRED'
 1272 | void LogMessage::SendToLog() EXCLUSIVE_LOCKS_REQUIRED(log_mutex) {
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~
/build/source/ortools/base/logging.cc:1396:31: error: expected initializer before 'EXCLUSIVE_LOCKS_REQUIRED'
 1396 | void LogMessage::SendToSink() EXCLUSIVE_LOCKS_REQUIRED(log_mutex) {
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~
/build/source/ortools/base/logging.cc:1409:37: error: expected initializer before 'EXCLUSIVE_LOCKS_REQUIRED'
 1409 | void LogMessage::SendToSinkAndLog() EXCLUSIVE_LOCKS_REQUIRED(log_mutex) {
      |                                     ^~~~~~~~~~~~~~~~~~~~~~~~
/build/source/ortools/base/logging.cc:1415:36: error: expected initializer before 'EXCLUSIVE_LOCKS_REQUIRED'
 1415 | void LogMessage::SaveOrSendToLog() EXCLUSIVE_LOCKS_REQUIRED(log_mutex) {
      |                                    ^~~~~~~~~~~~~~~~~~~~~~~~
/build/source/ortools/base/logging.cc:1429:40: error: expected initializer before 'EXCLUSIVE_LOCKS_REQUIRED'
 1429 | void LogMessage::WriteToStringAndLog() EXCLUSIVE_LOCKS_REQUIRED(log_mutex) {
      |                                        ^~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [ortools/base/CMakeFiles/ortools_base.dir/build.make:132: ortools/base/CMakeFiles/ortools_base.dir/logging.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1293: ortools/base/CMakeFiles/ortools_base.dir/all] Error 2
```
