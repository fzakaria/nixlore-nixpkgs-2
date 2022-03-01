From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Tue, 01 Mar 2022 22:58:01 +0000
Message-ID: <147503.c1055943897@nixpkgs.nixlore.dev>
In-Reply-To: <147503@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#issuecomment-1055943897
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something seems to be wrong with `pkgconf` on aarch64-darwin. When I run the link step manually, it is killed due to an invalid signature.

```
default	17:57:30.061889-0500	kernel	CODE SIGNING: cs_invalid_page(0x1043e0000): p=42113[pkgconf] final status 0x23000200, denying page sending SIGKILL
default	17:57:30.061911-0500	kernel	CODE SIGNING: process 42113[pkgconf]: rejecting invalid page at address 0x1043e0000 from offset 0x8000 in file "/nix/store/q7j2ygnd3xj0k00dc450y47yn4c4hnzf-pkgconf-1.7.4-lib/lib/libpkgconf.3.dylib" (cs_mtime:1.0 == mtime:1.0) (signed:1 validated:1 tainted:1 nx:0 wpmapped:0 dirty:0 depth:0)
default	17:57:30.063328-0500	kernel	CODE SIGNING: process 42113[pkgconf]: rejecting invalid page at address 0x1043e0000 from offset 0x8000 in file "/nix/store/q7j2ygnd3xj0k00dc450y47yn4c4hnzf-pkgconf-1.7.4-lib/lib/libpkgconf.3.dylib" (cs_mtime:1.0 == mtime:1.0) (signed:1 validated:1 tainted:1 nx:0 wpmapped:0 dirty:0 depth:0)
default	17:57:30.063366-0500	kernel	pkgconf[42113] Corpse allowed 1 of 5
default	17:57:30.091727-0500	ReportCrash	Formulating fatal 309 report for corpse[42113] pkgconf
default	17:57:30.094407-0500	ReportCrash	no MetricKit for process pkgconf type 309 bundleId (null)
default	17:57:30.094608-0500	ReportCrash	Sending event: com.apple.stability.crash {"exceptionCodes":"0x0000000000000032, 0x00000001043e1aec(\n    50,\n    4366146284\n)EXC_BAD_ACCESSSIGKILL (Code Signature Invalid)UNKNOWN_0x32 at 0x00000001043e1aec","incidentID":"64553884-CE64-4052-B0E4-E0CA2DB5D3FA","logwritten":0,"process":"pkgconf","responsibleApp":"iTerm2","terminationReasonExceptionCode":"0x2","terminationReasonNamespace":"CODESIGNING"}
default	17:57:30.094930-0500	analyticsd	Received event: com.apple.stability.crash {"exceptionCodes":"0x0000000000000032, 0x00000001043e1aec(\n    50,\n    4366146284\n)EXC_BAD_ACCESSSIGKILL (Code Signature Invalid)UNKNOWN_0x32 at 0x00000001043e1aec","incidentID":"64553884-CE64-4052-B0E4-E0CA2DB5D3FA","logwritten":0,"process":"pkgconf","responsibleApp":"iTerm2","terminationReasonExceptionCode":"0x2","terminationReasonNamespace":"CODESIGNING"}
default	17:57:30.095097-0500	analyticsd	Aggregated. Transform: StabilityCrashNumerator3WithBundleVersion Dirty: 1 Event: com.apple.stability.crash {"exceptionCodes":"0x0000000000000032, 0x00000001043e1aec(\n    50,\n    4366146284\n)EXC_BAD_ACCESSSIGKILL (Code Signature Invalid)UNKNOWN_0x32 at 0x00000001043e1aec","incidentID":"64553884-CE64-4052-B0E4-E0CA2DB5D3FA","logwritten":0,"process":"pkgconf","responsibleApp":"iTerm2","terminationReasonExceptionCode":"0x2","terminationReasonNamespace":"CODESIGNING","timestamp":1646175450094545}
default	17:57:30.095211-0500	analyticsd	Aggregated. Transform: StabilityCrashNumerator3 Dirty: 1 Event: com.apple.stability.crash {"exceptionCodes":"0x0000000000000032, 0x00000001043e1aec(\n    50,\n    4366146284\n)EXC_BAD_ACCESSSIGKILL (Code Signature Invalid)UNKNOWN_0x32 at 0x00000001043e1aec","incidentID":"64553884-CE64-4052-B0E4-E0CA2DB5D3FA","logwritten":0,"process":"pkgconf","responsibleApp":"iTerm2","terminationReasonExceptionCode":"0x2","terminationReasonNamespace":"CODESIGNING","timestamp":1646175450094545}
default	17:57:30.095323-0500	analyticsd	Aggregated. Transform: StabilityCrashNumerator3WithIncidentID Dirty: 1 Event: com.apple.stability.crash {"exceptionCodes":"0x0000000000000032, 0x00000001043e1aec(\n    50,\n    4366146284\n)EXC_BAD_ACCESSSIGKILL (Code Signature Invalid)UNKNOWN_0x32 at 0x00000001043e1aec","incidentID":"64553884-CE64-4052-B0E4-E0CA2DB5D3FA","logwritten":0,"process":"pkgconf","responsibleApp":"iTerm2","terminationReasonExceptionCode":"0x2","terminationReasonNamespace":"CODESIGNING","timestamp":1646175450094545}
```
