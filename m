From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Sun, 22 May 2022 18:47:30 +0000
Message-ID: <172749.c1133952466@nixpkgs.nixlore.dev>
In-Reply-To: <172749@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1133952466
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is why lua is getting killed. It looks like a codesigning issue with the `binaryWrapper` that was introduced in staging.
```
Translated Report (Full Report Below)
-------------------------------------

Incident Identifier: D3F22F82-1FD7-4F98-83C9-84216E3802B4
CrashReporter Key:   E2FFED06-E6C8-B5A0-2FB3-130A4763A6F2
Hardware Model:      MacBookPro17,1
Process:             lua [67977]
Path:                /Volumes/VOLUME/*/lua
Identifier:          lua
Version:             ???
Code Type:           ARM-64 (Native)
Role:                Unspecified
Parent Process:      bash [67945]
Coalition:           org.nixos.nix-daemon [79]
Responsible Process: nix [127]

Date/Time:           2022-05-17 21:10:01.4506 -0400
Launch Time:         2022-05-17 21:10:01.3506 -0400
OS Version:          macOS 12.3.1 (21E258)
Release Type:        User
Report Version:      104

Exception Type:  EXC_BAD_ACCESS (SIGKILL (Code Signature Invalid))
Exception Subtype: UNKNOWN_0x32 at 0x0000000100d64000
Exception Codes: 0x0000000000000032, 0x0000000100d64000
VM Region Info: 0x100d64000 is in 0x100d64000-0x100d6c000;  bytes after start: 0  bytes before end: 32767
      REGION TYPE                    START - END         [ VSIZE] PRT/MAX SHRMOD  REGION DETAIL
      UNUSED SPACE AT START
--->  mapped file                 100d64000-100d6c000    [   32K] r-x/r-x SM=COW  ...t_id=a65ec1eb
      mapped file                 100d6c000-100d70000    [   16K] rw-/rw- SM=COW  ...t_id=a65ec1eb
Exception Note:  EXC_CORPSE_NOTIFY
Termination Reason: CODESIGNING 2 

Highlighted by Thread:  0

Backtrace not available

No thread state (register information) available

Binary Images:
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???

Error Formulating Crash Report:
_dyld_process_info_create failed with 6
dyld_process_snapshot_get_shared_cache failed
Failed to create CSSymbolicatorRef - corpse still valid ¯\_(ツ)_/¯
thread_get_state(PAGEIN) returned 0x10000003: (ipc/send) invalid destination port
thread_get_state(EXCEPTION) returned 0x10000003: (ipc/send) invalid destination port
thread_get_state(FLAVOR) returned 0x10000003: (ipc/send) invalid destination port

EOF

-----------
Full Report
-----------

{"app_name":"lua","timestamp":"2022-05-17 21:10:08.00 -0400","app_version":"","slice_uuid":"00000000-0000-0000-0000-000000000000","build_version":"","platform":0,"share_with_app_devs":0,"is_first_party":1,"bug_type":"309","os_version":"macOS 12.3.1 (21E258)","incident_id":"D3F22F82-1FD7-4F98-83C9-84216E3802B4","name":"lua"}
{
  "uptime" : 130000,
  "procLaunch" : "2022-05-17 21:10:01.3506 -0400",
  "procRole" : "Unspecified",
  "version" : 2,
  "userID" : 302,
  "deployVersion" : 210,
  "modelCode" : "MacBookPro17,1",
  "procStartAbsTime" : 3314279617860,
  "coalitionID" : 79,
  "osVersion" : {
    "train" : "macOS 12.3.1",
    "build" : "21E258",
    "releaseType" : "User"
  },
  "captureTime" : "2022-05-17 21:10:01.4506 -0400",
  "incident" : "D3F22F82-1FD7-4F98-83C9-84216E3802B4",
  "bug_type" : "309",
  "pid" : 67977,
  "procExitAbsTime" : 3314282012480,
  "translated" : false,
  "cpuType" : "ARM-64",
  "procName" : "lua",
  "procPath" : "\/Volumes\/VOLUME\/*\/lua",
  "parentProc" : "bash",
  "parentPid" : 67945,
  "coalitionName" : "org.nixos.nix-daemon",
  "crashReporterKey" : "E2FFED06-E6C8-B5A0-2FB3-130A4763A6F2",
  "responsiblePid" : 127,
  "responsibleProc" : "nix",
  "wakeTime" : 1722,
  "sleepWakeUUID" : "4FBB9758-0D22-4F9E-B8B4-9F9324F63C59",
  "sip" : "enabled",
  "vmRegionInfo" : "0x100d64000 is in 0x100d64000-0x100d6c000;  bytes after start: 0  bytes before end: 32767\n      REGION TYPE                    START - END         [ VSIZE] PRT\/MAX SHRMOD  REGION DETAIL\n      UNUSED SPACE AT START\n--->  mapped file                 100d64000-100d6c000    [   32K] r-x\/r-x SM=COW  ...t_id=a65ec1eb\n      mapped file                 100d6c000-100d70000    [   16K] rw-\/rw- SM=COW  ...t_id=a65ec1eb",
  "isCorpse" : 1,
  "exception" : {"codes":"0x0000000000000032, 0x0000000100d64000","rawCodes":[50,4309008384],"type":"EXC_BAD_ACCESS","signal":"SIGKILL (Code Signature Invalid)","subtype":"UNKNOWN_0x32 at 0x0000000100d64000"},
  "termination" : {"namespace":"CODESIGNING","flags":0,"code":2},
  "vmregioninfo" : "0x100d64000 is in 0x100d64000-0x100d6c000;  bytes after start: 0  bytes before end: 32767\n      REGION TYPE                    START - END         [ VSIZE] PRT\/MAX SHRMOD  REGION DETAIL\n      UNUSED SPACE AT START\n--->  mapped file                 100d64000-100d6c000    [   32K] r-x\/r-x SM=COW  ...t_id=a65ec1eb\n      mapped file                 100d6c000-100d70000    [   16K] rw-\/rw- SM=COW  ...t_id=a65ec1eb",
  "extMods" : {"caller":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"system":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"targeted":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"warnings":0},
  "usedImages" : [
  {
    "size" : 0,
    "source" : "A",
    "base" : 0,
    "uuid" : "00000000-0000-0000-0000-000000000000"
  }
],
  "legacyInfo" : {
  "threadHighlighted" : 0
},
  "reportNotes" : [
  "_dyld_process_info_create failed with 6",
  "dyld_process_snapshot_get_shared_cache failed",
  "Failed to create CSSymbolicatorRef - corpse still valid ¯\\_(ツ)_\/¯",
  "thread_get_state(PAGEIN) returned 0x10000003: (ipc\/send) invalid destination port",
  "thread_get_state(EXCEPTION) returned 0x10000003: (ipc\/send) invalid destination port",
  "thread_get_state(FLAVOR) returned 0x10000003: (ipc\/send) invalid destination port"
]
}
```
