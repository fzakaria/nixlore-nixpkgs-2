From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Tue, 04 Apr 2023 04:11:17 +0000
Message-ID: <224090.c1495319957@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1495319957
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `flutter run` still fails for me; tested with `4672731196460418db3158e74b04ee9dc8e0f18b`.
It still tries to write `/bin/cache/artifacts` into the nix store.

`flutter run` error log
```
✦ ❯ flutter run

Oops; flutter has exited unexpectedly: "FileSystemException: Creation failed, path = '/nix/store/jnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9/bin/cache/artifacts' (OS Error: Read-only file system, errno = 30)".
A crash report has been written to /home/arch/dartProjects/project/flutter_02.log.
This crash may already be reported. Check GitHub for similar crashes.
https://github.com/flutter/flutter/issues?q=is%3Aissue+FileSystemException%3A+Creation+failed%2C+path+%3D+%27%2Fnix%2Fstore%2Fjnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9%2Fbin%2Fcache%2Fartifacts%27+%28OS+Error%3A+Read-only+file+system%2C+errno+%3D+30%29

To report your crash to the Flutter team, first read the guide to filing a bug.
https://flutter.dev/docs/resources/bug-reports

Create a new GitHub issue by pasting this link into your browser and completing the issue template. Thank you!
https://github.com/flutter/flutter/issues/new?title=%5Btool_crash%5D+FileSystemException%3A+Creation+failed%2C+OS+Error%3A+Read-only+file+system%2C+errno+%3D+30&body=%23%23+Command%0A%60%60%60%0Aflutter+--no-version-check+run%0A%60%60%60%0A%0A%23%23+Steps+to+Reproduce%0A1.+...%0A2.+...%0A3.+...%0A%0A%23%23+Logs%0AFileSystemException%3A+Creation+failed%2C+OS+Error%3A+Read-only+file+system%2C+errno+%3D+30%0A%60%60%60%0A%230++++++_Directory.createSync+%28dart%3Aio%2Fdirectory_impl.dart%3A129%3A7%29%0A%231++++++ForwardingDirectory.createSync+%28package%3Afile%2Fsrc%2Fforwarding%2Fforwarding_directory.dart%3A20%3A16%29%0A%232++++++ErrorHandlingDirectory.createSync.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A434%3A22%29%0A%233++++++_runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A600%3A14%29%0A%234++++++ErrorHandlingDirectory.createSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A433%3A12%29%0A%235++++++Cache.getCacheDir+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A555%3A11%29%0A%236++++++Cache.getCacheArtifacts+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A565%3A36%29%0A%237++++++Cache.getArtifactDirectory+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A573%3A12%29%0A%238++++++new+FuchsiaArtifacts.find+%28package%3Aflutter_tools%2Fsrc%2Ffuchsia%2Ffuchsia_sdk.dart%3A122%3A42%29%0A%239++++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A230%3A48%29%0A%2310+++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A104%3A42%29%0A%2311+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3Acollection-patch%2Fcompact_hash.dart%3A535%3A23%29%0A%2312+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A92%3A20%29%0A%2313+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A121%3A32%29%0A%2314+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A119%3A24%29%0A%2315+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A119%3A24%29%0A%2316+++++fuchsiaArtifacts+%28package%3Aflutter_tools%2Fsrc%2Fglobals.dart%3A65%3A51%29%0A%2317+++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A236%3A35%29%0A%2318+++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A104%3A42%29%0A%2319+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3Acollection-patch%2Fcompact_hash.dart%3A535%3A23%29%0A%2320+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A92%3A20%29%0A%2321+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A121%3A32%29%0A%2322+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A119%3A24%29%0A%2323+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A119%3A24%29%0A%2324+++++fuchsiaWorkflow+%28package%3Aflutter_tools%2Fsrc%2Ffuchsia%2Ffuchsia_workflow.dart%3A12%3A49%29%0A%60%60%60%0A%60%60%60%0Aencountered+exception%3A+FileSystemException%3A+Creation+failed%2C+path+%3D+%27%2Fnix%2Fstore%2Fjnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9%2Fbin%2Fcache%2Fartifacts%27+%28OS+Error%3A+Read-only+file+system%2C+errno+%3D+30%29%0A%0A%230++++++_Directory.createSync+%28dart%3Aio%2Fdirectory_impl.dart%3A129%3A7%29%0A%231++++++ForwardingDirectory.createSync+%28package%3Afile%2Fsrc%2Fforwarding%2Fforwarding_directory.dart%3A20%3A16%29%0A%232++++++ErrorHandlingDirectory.createSync.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A434%3A22%29%0A%233++++++_runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A600%3A14%29%0A%234++++++ErrorHandlingDirectory.createSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A433%3A12%29%0A%235++++++Cache.getCacheDir+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A555%3A11%29%0A%236++++++Cache.getCacheArtifacts+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A565%3A36%29%0A%237++++++Cache.getArtifactDirectory+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A573%3A12%29%0A%238++++++new+FuchsiaArtifacts.find+%28package%3Aflutter_tools%2Fsrc%2Ffuchsia%2Ffuchsia_sdk.dart%3A122%3A42%29%0A%239++++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A230%3A48%29%0A%2310+++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A104%3A42%29%0A%2311+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3Acollection-patch%2Fcompact_hash.dart%3A535%3A23%29%0A%2312+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A92%3A20%29%0A%2313+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A121%3A32%29%0A%2314+++++fuchsiaArtifacts+%28package%3Aflutter_tools%2Fsrc%2Fglobals.dart%3A65%3A51%29%0A%2315+++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A236%3A35%29%0A%2316+++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A104%3A42%29%0A%2317+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3Acollection-patch%2Fcompact_hash.dart%3A535%3A23%29%0A%2318+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A92%3A20%29%0A%2319+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A121%3A32%29%0A%2320+++++fuchsiaWorkflow+%28package%3Aflutter_tools%2Fsrc%2Ffuchsia%2Ffuchsia_workflow.dart%3A12%3A49%29%0A%2321+++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A197%3A26%29%0A%2322+++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A104%3A42%29%0A%2323+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3Acollection-patch%2Fcompact_hash.dart%3A535%3A23%29%0A%2324+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A92%3A20%29%0A%2325+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A121%3A32%29%0A%2326+++++deviceManager+%28package%3Aflutter_tools%2Fsrc%2Fglobals.dart%3A55%3A45%29%0A%2327+++++_DefaultDoctorValidatorsProvider.validators+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A166%3A19%29%0A%2328+++++Doctor.validators+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A229%3A47%29%0A%2329+++++Doctor.startValidatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A235%3A45%29%0A%2330+++++DoctorText._validatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A739%3A60%29%0A%2331+++++DoctorText._validatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%29%0A%2332+++++DoctorText._runDiagnosis+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A743%3A53%29%0A%2333+++++DoctorText.piiStrippedText+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A736%3A47%29%0A%2334+++++DoctorText.piiStrippedText+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%29%0A%2335+++++CrashReporter.informUser+%28package%3Aflutter_tools%2Fsrc%2Freporting%2Fcrash_reporting.dart%3A92%3A32%29%0A%2336+++++_handleToolError+%28package%3Aflutter_tools%2Frunner.dart%3A169%3A36%29%0A%3Casynchronous+suspension%3E%0A%2337+++++AppContext.run.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A150%3A19%29%0A%3Casynchronous+suspension%3E%0A%2338+++++main+%28package%3Aflutter_tools%2Fexecutable.dart%3A91%3A3%29%0A%3Casynchronous+suspension%3E%0A%0A%60%60%60%0A%0A%23%23+Flutter+Application+Metadata%0A%2A%2AType%2A%2A%3A+malformed%0A%2A%2AVersion%2A%2A%3A+1.0.2%2B3%0A%2A%2AMaterial%2A%2A%3A+true%0A%2A%2AAndroid+X%2A%2A%3A+false%0A%2A%2AModule%2A%2A%3A+false%0A%2A%2APlugin%2A%2A%3A+false%0A%2A%2AAndroid+package%2A%2A%3A+null%0A%2A%2AiOS+bundle+identifier%2A%2A%3A+null%0A%2A%2ACreation+channel%2A%2A%3A+null%0A%2A%2ACreation+framework+version%2A%2A%3A+null%0A%23%23%23+Plugins%0Afile_picker-5.2.6%0Aflutter_archive-5.0.0%0Aflutter_plugin_android_lifecycle-2.0.9%0Afluttertoast-8.2.1%0Amcumgr_flutter-0.1.1%2B1%0Anordic_dfu-6.0.1%0Apath_provider-2.0.13%0Apath_provider_android-2.0.24%0Apath_provider_foundation-2.1.3%0Apath_provider_linux-2.1.10%0Apath_provider_windows-2.1.5%0Apermission_handler-10.2.0%0Apermission_handler_android-10.2.0%0Apermission_handler_apple-9.0.7%0Apermission_handler_windows-0.1.2%0Aplugin%0Aprinting-5.10.1%0Aquick_blue%0Ashare_plus-6.3.1%0Ashared_preferences-2.0.18%0Ashared_preferences_android-2.0.17%0Ashared_preferences_foundation-2.1.5%0Ashared_preferences_linux-2.1.5%0Ashared_preferences_web-2.0.6%0Ashared_preferences_windows-2.1.5%0Asqflite-2.2.5%0Aurl_launcher_linux-3.0.4%0Aurl_launcher_web-2.0.16%0Aurl_launcher_windows-3.0.5%0A%0A&labels=tool%2Csevere%3A+crash
```
`flutter doctor -v`
```
✦ ❯ flutter doctor -v
[  +55 ms] executing: uname -m
[  +23 ms] Exit code 0 from: uname -m
[        ] x86_64
[   +3 ms] executing: [/nix/store/jnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9/] git -c log.showSignature=false --git-dir .git log -n 1 --pretty=format:%H
[   +5 ms] Exit code 0 from: git -c log.showSignature=false --git-dir .git log -n 1 --pretty=format:%H
[        ] 62bd79521d8d007524e351747471ba66696fc2d4
[        ] executing: [/nix/store/jnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9/] git --git-dir .git tag --points-at 62bd79521d8d007524e351747471ba66696fc2d4
[  +13 ms] Exit code 0 from: git --git-dir .git tag --points-at 62bd79521d8d007524e351747471ba66696fc2d4
[        ] 3.7.9
[  +38 ms] executing: [/nix/store/jnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9/] git --git-dir .git rev-parse --abbrev-ref HEAD
[   +5 ms] Exit code 0 from: git --git-dir .git rev-parse --abbrev-ref HEAD
[        ] stable
[  +65 ms] executing: [/nix/store/jnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9/] git --git-dir .git rev-parse --abbrev-ref HEAD
[   +5 ms] Exit code 0 from: git --git-dir .git rev-parse --abbrev-ref HEAD
[        ] stable
[        ] Skipping request to fetchTags - on well known channel stable.
[        ] executing: [/nix/store/jnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9/] git --git-dir .git tag --points-at HEAD
[  +12 ms] Exit code 0 from: git --git-dir .git tag --points-at HEAD
[        ] 3.7.9
[   +6 ms] executing: /nix/store/pca9sm05hbnybm11z8wh3ixi5l7f92q9-android-studio-stable-2021.3.1.17-unwrapped/jre/bin/java -version
[  +76 ms] Exit code 0 from: /nix/store/pca9sm05hbnybm11z8wh3ixi5l7f92q9-android-studio-stable-2021.3.1.17-unwrapped/jre/bin/java -version
[        ] openjdk version "11.0.13" 2021-10-19
           OpenJDK Runtime Environment (build 11.0.13+0-b1751.21-8125866)
           OpenJDK 64-Bit Server VM (build 11.0.13+0-b1751.21-8125866, mixed mode)
[   +4 ms] executing: [/nix/store/jnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9/] git --git-dir .git rev-parse --abbrev-ref --symbolic @{upstream}
[   +6 ms] Exit code 0 from: git --git-dir .git rev-parse --abbrev-ref --symbolic @{upstream}
[        ] origin/stable
[        ] executing: [/nix/store/jnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9/] git --git-dir .git ls-remote --get-url origin
[   +5 ms] Exit code 0 from: git --git-dir .git ls-remote --get-url origin
[        ] https://github.com/flutter/flutter.git
[   +1 ms] executing: /nix/store/pca9sm05hbnybm11z8wh3ixi5l7f92q9-android-studio-stable-2021.3.1.17-unwrapped/jre/bin/java -version
[  +74 ms] Exit code 0 from: /nix/store/pca9sm05hbnybm11z8wh3ixi5l7f92q9-android-studio-stable-2021.3.1.17-unwrapped/jre/bin/java -version
[        ] openjdk version "11.0.13" 2021-10-19
           OpenJDK Runtime Environment (build 11.0.13+0-b1751.21-8125866)
           OpenJDK 64-Bit Server VM (build 11.0.13+0-b1751.21-8125866, mixed mode)
[  +18 ms] "flutter doctor" took 280ms.

[   +4 ms] Sending crash report to Google.
[ +764 ms] Crash report sent (report ID: 191095b2d93ff327)
[        ] Oops; flutter has exited unexpectedly: "FileSystemException: Creation failed, path = '/nix/store/jnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9/bin/cache/artifacts' (OS Error: Read-only file system, errno = 30)".
[   +4 ms] executing: /nix/store/pca9sm05hbnybm11z8wh3ixi5l7f92q9-android-studio-stable-2021.3.1.17-unwrapped/jre/bin/java -version
[  +75 ms] Exit code 0 from: /nix/store/pca9sm05hbnybm11z8wh3ixi5l7f92q9-android-studio-stable-2021.3.1.17-unwrapped/jre/bin/java -version
[        ] openjdk version "11.0.13" 2021-10-19
           OpenJDK Runtime Environment (build 11.0.13+0-b1751.21-8125866)
           OpenJDK 64-Bit Server VM (build 11.0.13+0-b1751.21-8125866, mixed mode)
[   +3 ms] A crash report has been written to /home/arch/dartProjects/project/flutter_08.log.
[        ] This crash may already be reported. Check GitHub for similar crashes.
[        ]
https://github.com/flutter/flutter/issues?q=is%3Aissue+FileSystemException%3A+Creation+failed%2C+path+%3D+%27%2Fnix%2Fstore%2Fjnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9%2Fbin%2Fcache%2Fartifacts%27+%28OS+Error%3A+Read-only+
file+system%2C+errno+%3D+30%29

[   +1 ms] To report your crash to the Flutter team, first read the guide to filing a bug.
[        ] https://flutter.dev/docs/resources/bug-reports

[        ] Create a new GitHub issue by pasting this link into your browser and completing the issue template. Thank you!
[   +1 ms] executing: /nix/store/pca9sm05hbnybm11z8wh3ixi5l7f92q9-android-studio-stable-2021.3.1.17-unwrapped/jre/bin/java -version
[  +73 ms] Exit code 0 from: /nix/store/pca9sm05hbnybm11z8wh3ixi5l7f92q9-android-studio-stable-2021.3.1.17-unwrapped/jre/bin/java -version
[        ] openjdk version "11.0.13" 2021-10-19
           OpenJDK Runtime Environment (build 11.0.13+0-b1751.21-8125866)
           OpenJDK 64-Bit Server VM (build 11.0.13+0-b1751.21-8125866, mixed mode)
[   +7 ms] No .metadata file found at /home/arch/dartProjects/project/.metadata.
[   +6 ms]
https://github.com/flutter/flutter/issues/new?title=%5Btool_crash%5D+FileSystemException%3A+Creation+failed%2C+OS+Error%3A+Read-only+file+system%2C+errno+%3D+30&body=%23%23+Command%0A%60%60%60%0Aflutter+--no-version-check+doctor+-v%0A%60
%60%60%0A%0A%23%23+Steps+to+Reproduce%0A1.+...%0A2.+...%0A3.+...%0A%0A%23%23+Logs%0AFileSystemException%3A+Creation+failed%2C+OS+Error%3A+Read-only+file+system%2C+errno+%3D+30%0A%60%60%60%0A%230++++++_Directory.createSync+%28dart%3Aio%2F
directory_impl.dart%3A129%3A7%29%0A%231++++++ForwardingDirectory.createSync+%28package%3Afile%2Fsrc%2Fforwarding%2Fforwarding_directory.dart%3A20%3A16%29%0A%232++++++ErrorHandlingDirectory.createSync.%3Canonymous+closure%3E+%28package%3A
flutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A434%3A22%29%0A%233++++++_runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A600%3A14%29%0A%234++++++ErrorHandlingDirectory.createSync+%28package%3Aflutter_tool
s%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A433%3A12%29%0A%235++++++Cache.getCacheDir+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A555%3A11%29%0A%236++++++Cache.getCacheArtifacts+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A565%3A36%
29%0A%237++++++Cache.getArtifactDirectory+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A573%3A12%29%0A%238++++++new+FuchsiaArtifacts.find+%28package%3Aflutter_tools%2Fsrc%2Ffuchsia%2Ffuchsia_sdk.dart%3A122%3A42%29%0A%239++++++runInCont
ext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A230%3A48%29%0A%2310+++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A104%3A42%29%0A%
2311+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3Acollection-patch%2Fcompact_hash.dart%3A535%3A23%29%0A%2312+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A92%3A20%29%0A%2313+++++AppContext.
get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A121%3A32%29%0A%2314+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A119%3A24%29%0A%2315+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2
Fcontext.dart%3A119%3A24%29%0A%2316+++++fuchsiaArtifacts+%28package%3Aflutter_tools%2Fsrc%2Fglobals.dart%3A65%3A51%29%0A%2317+++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A236%3A35%29%0
A%2318+++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A104%3A42%29%0A%2319+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3Acollection-patch%2Fcompact_hash.dart%3A535%3A23
%29%0A%2320+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A92%3A20%29%0A%2321+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A121%3A32%29%0A%2322+++++AppContext.ge
t+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A119%3A24%29%0A%2323+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A119%3A24%29%0A%2324+++++fuchsiaWorkflow+%28package%3Aflutter_tools%2Fsrc%2Ffuchsia
%2Ffuchsia_workflow.dart%3A12%3A49%29%0A%60%60%60%0A%60%60%60%0Aencountered+exception%3A+FileSystemException%3A+Creation+failed%2C+path+%3D+%27%2Fnix%2Fstore%2Fjnwvgnqxabsfpja8440i95iybx4y260b-flutter-unwrapped-3.7.9%2Fbin%2Fcache%2Farti
facts%27+%28OS+Error%3A+Read-only+file+system%2C+errno+%3D+30%29%0A%0A%230++++++_Directory.createSync+%28dart%3Aio%2Fdirectory_impl.dart%3A129%3A7%29%0A%231++++++ForwardingDirectory.createSync+%28package%3Afile%2Fsrc%2Fforwarding%2Fforwa
rding_directory.dart%3A20%3A16%29%0A%232++++++ErrorHandlingDirectory.createSync.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A434%3A22%29%0A%233++++++_runSync+%28package%3Aflutter_tools%2Fsrc%
2Fbase%2Ferror_handling_io.dart%3A600%3A14%29%0A%234++++++ErrorHandlingDirectory.createSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A433%3A12%29%0A%235++++++Cache.getCacheDir+%28package%3Aflutter_tools%2Fsrc%2Fc
ache.dart%3A555%3A11%29%0A%236++++++Cache.getCacheArtifacts+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A565%3A36%29%0A%237++++++Cache.getArtifactDirectory+%28package%3Aflutter_tools%2Fsrc%2Fcache.dart%3A573%3A12%29%0A%238++++++new+Fu
chsiaArtifacts.find+%28package%3Aflutter_tools%2Fsrc%2Ffuchsia%2Ffuchsia_sdk.dart%3A122%3A42%29%0A%239++++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A230%3A48%29%0A%2310+++++AppContext.
_generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A104%3A42%29%0A%2311+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3Acollection-patch%2Fcompact_hash.dart%3A535%3A23%29%0A%2312+++++AppCon
text._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A92%3A20%29%0A%2313+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A121%3A32%29%0A%2314+++++fuchsiaArtifacts+%28package%3Aflutt
er_tools%2Fsrc%2Fglobals.dart%3A65%3A51%29%0A%2315+++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A236%3A35%29%0A%2316+++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28packa
ge%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A104%3A42%29%0A%2317+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3Acollection-patch%2Fcompact_hash.dart%3A535%3A23%29%0A%2318+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%
2Fsrc%2Fbase%2Fcontext.dart%3A92%3A20%29%0A%2319+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A121%3A32%29%0A%2320+++++fuchsiaWorkflow+%28package%3Aflutter_tools%2Fsrc%2Ffuchsia%2Ffuchsia_workflow.dart%3A12%
3A49%29%0A%2321+++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A197%3A26%29%0A%2322+++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fc
ontext.dart%3A104%3A42%29%0A%2323+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3Acollection-patch%2Fcompact_hash.dart%3A535%3A23%29%0A%2324+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A92%3A
20%29%0A%2325+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A121%3A32%29%0A%2326+++++deviceManager+%28package%3Aflutter_tools%2Fsrc%2Fglobals.dart%3A55%3A45%29%0A%2327+++++_DefaultDoctorValidatorsProvider.val
idators+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A166%3A19%29%0A%2328+++++Doctor.validators+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A229%3A47%29%0A%2329+++++Doctor.startValidatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoc
tor.dart%3A235%3A45%29%0A%2330+++++DoctorText._validatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A739%3A60%29%0A%2331+++++DoctorText._validatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%29%0A%2332+++++DoctorText._r
unDiagnosis+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A743%3A53%29%0A%2333+++++DoctorText.piiStrippedText+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A736%3A47%29%0A%2334+++++DoctorText.piiStrippedText+%28package%3Aflutter_tool
s%2Fsrc%2Fdoctor.dart%29%0A%2335+++++CrashReporter.informUser+%28package%3Aflutter_tools%2Fsrc%2Freporting%2Fcrash_reporting.dart%3A92%3A32%29%0A%2336+++++_handleToolError+%28package%3Aflutter_tools%2Frunner.dart%3A169%3A36%29%0A%3Casync
hronous+suspension%3E%0A%2337+++++AppContext.run.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A150%3A19%29%0A%3Casynchronous+suspension%3E%0A%2338+++++main+%28package%3Aflutter_tools%2Fexecutable.dart%3
A91%3A3%29%0A%3Casynchronous+suspension%3E%0A%0A%60%60%60%0A%0A%23%23+Flutter+Application+Metadata%0A%2A%2AType%2A%2A%3A+malformed%0A%2A%2AVersion%2A%2A%3A+1.0.2%2B3%0A%2A%2AMaterial%2A%2A%3A+true%0A%2A%2AAndroid+X%2A%2A%3A+false%0A%2A%2
AModule%2A%2A%3A+false%0A%2A%2APlugin%2A%2A%3A+false%0A%2A%2AAndroid+package%2A%2A%3A+null%0A%2A%2AiOS+bundle+identifier%2A%2A%3A+null%0A%2A%2ACreation+channel%2A%2A%3A+null%0A%2A%2ACreation+framework+version%2A%2A%3A+null%0A%23%23%23+Pl
ugins%0Afile_picker-5.2.6%0Aflutter_archive-5.0.0%0Aflutter_plugin_android_lifecycle-2.0.9%0Afluttertoast-8.2.1%0Amcumgr_flutter-0.1.1%2B1%0Anordic_dfu-6.0.1%0Apath_provider-2.0.13%0Apath_provider_android-2.0.24%0Apath_provider_foundatio
n-2.1.3%0Apath_provider_linux-2.1.10%0Apath_provider_windows-2.1.5%0Apermission_handler-10.2.0%0Apermission_handler_android-10.2.0%0Apermission_handler_apple-9.0.7%0Apermission_handler_windows-0.1.2%0Aplugin%0Aprinting-5.10.1%0Aquick_blu
e%0Ashare_plus-6.3.1%0Ashared_preferences-2.0.18%0Ashared_preferences_android-2.0.17%0Ashared_preferences_foundation-2.1.5%0Ashared_preferences_linux-2.1.5%0Ashared_preferences_web-2.0.6%0Ashared_preferences_windows-2.1.5%0Asqflite-2.2.5
%0Aurl_launcher_linux-3.0.4%0Aurl_launcher_web-2.0.16%0Aurl_launcher_windows-3.0.5%0A%0A&labels=tool%2Csevere%3A+crash

[   +9 ms] ensureAnalyticsSent: 0ms
[        ] Running 0 shutdown hooks
[        ] Shutdown hooks complete
[        ] exiting with code 1
```
