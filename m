From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Wed, 11 Jan 2023 17:38:54 +0000
Message-ID: <157862.c1379250237@nixpkgs.nixlore.dev>
In-Reply-To: <157862@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#issuecomment-1379250237
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #209801 merged it's a chance to dust this off. Rebased to master and fixed the dependencies and linking issues from before. However, attempting to load the QGIS.app for either qgis or qgis-ltr fails with the following crash report. Any suggestions @NixOS/darwin-maintainers?
```
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------

Process:               QGIS [45199]
Path:                  /Volumes/VOLUME/*/QGIS.app/Contents/MacOS/QGIS
Identifier:            org.qgis.qgis3
Version:               3.28.2 (3.28.2 (exported))
Code Type:             ARM-64 (Native)
Parent Process:        launchd [1]
User ID:               501

Date/Time:             2023-01-11 11:18:43.4045 -0500
OS Version:            macOS 13.1 (22C65)
Report Version:        12
Anonymous UUID:        EFA3F67E-B6A3-CBFF-B0CE-8139B7515F3A

Sleep/Wake UUID:       C5799FA7-6E4C-4286-B156-47BAA862AF96

Time Awake Since Boot: 1300000 seconds
Time Since Wake:       47222 seconds

System Integrity Protection: enabled

Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000

Application Specific Information:
abort() called


Kernel Triage:
VM - pmap_enter retried due to resource shortage
VM - pmap_enter retried due to resource shortage
VM - pmap_enter retried due to resource shortage
VM - pmap_enter retried due to resource shortage
VM - pmap_enter retried due to resource shortage


Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   libsystem_kernel.dylib        	       0x19fa4e1b0 __pthread_kill + 8
1   libsystem_pthread.dylib       	       0x19fa84cec pthread_kill + 288
2   libsystem_c.dylib             	       0x19f9be2c8 abort + 180
3   ???                           	       0x1020b0810 myMessageOutput(QtMsgType, QMessageLogContext const&, QString const&) + 1052
4   ???                           	       0x1043a0948 ???
5   ???                           	       0x10439ba30 ???
6   ???                           	       0x104664064 QMessageLogger::fatal(char const*, ...) const + 56
7   ???                           	       0x103e6ef5c QGuiApplicationPrivate::createPlatformIntegration() + 7296
8   ???                           	       0x103e6ef80 QGuiApplicationPrivate::createEventDispatcher() + 36
9   ???                           	       0x10456c554 QCoreApplicationPrivate::init() + 1472
10  ???                           	       0x103e692ec QGuiApplicationPrivate::init() + 68
11  ???                           	       0x102a2c5fc QApplicationPrivate::init() + 52
12  ???                           	       0x102a2c5b0 QApplication::QApplication(int&, char**, int) + 164
13  ???                           	       0x10a22d0c4 QgsApplication::QgsApplication(int&, char**, bool, QString const&, QString const&) + 60
14  ???                           	       0x1020b335c main + 11012
15  dyld                          	       0x19f75be50 start + 2544

Thread 1:
0   libsystem_pthread.dylib       	       0x19fa7fe18 start_wqthread + 0

Thread 2:
0   libsystem_pthread.dylib       	       0x19fa7fe18 start_wqthread + 0

Thread 3:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x1167edb34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 4:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x1167edb34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 5:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x1167edb34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 6:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x1167edb34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 7:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x1167edb34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 8:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x1167edb34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 9:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x1167edb34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 10:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x117da1b34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 11:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x117da1b34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 12:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x117da1b34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 13:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x117da1b34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 14:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x117da1b34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 15:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x117da1b34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8

Thread 16:
0   libsystem_kernel.dylib        	       0x19fa49564 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x19fa85638 _pthread_cond_wait + 1232
2   ???                           	       0x117da1b34 blas_thread_server + 360
3   libsystem_pthread.dylib       	       0x19fa8506c _pthread_start + 148
4   libsystem_pthread.dylib       	       0x19fa7fe2c thread_start + 8


Thread 0 crashed with ARM Thread State (64-bit):
    x0: 0x0000000000000000   x1: 0x0000000000000000   x2: 0x0000000000000000   x3: 0x0000000000000000
    x4: 0x0000000010000800   x5: 0x000000000000001c   x6: 0x0000000000000000   x7: 0x0000000000011000
    x8: 0x220a5822ca787cc5   x9: 0x220a582330a6c645  x10: 0x0000000000179f41  x11: 0x00000000000f4da0
   x12: 0x000000014f600000  x13: 0x0000000104cdfd78  x14: 0x0000000000000000  x15: 0x0000000000000000
   x16: 0x0000000000000148  x17: 0x00000001ffc2c7f0  x18: 0x0000000000000000  x19: 0x0000000000000006
   x20: 0x00000001fadeba80  x21: 0x0000000000000103  x22: 0x00000001fadebb60  x23: 0x000000019fa8d120
   x24: 0x0000000000000000  x25: 0x0000000104298ac8  x26: 0x000060000296c498  x27: 0x0000600002968bc0
   x28: 0x0000000000000000   fp: 0x000000016dd61430   lr: 0x000000019fa84cec
    sp: 0x000000016dd61410   pc: 0x000000019fa4e1b0 cpsr: 0x40001000
   far: 0x0000000104607c28  esr: 0x56000080  Address size fault

Binary Images:
       0x19fa45000 -        0x19fa7dff3 libsystem_kernel.dylib (*) <aebf397e-e2ef-3a49-be58-23d4558511f6> /usr/lib/system/libsystem_kernel.dylib
       0x19fa7e000 -        0x19fa8affb libsystem_pthread.dylib (*) <132084c6-c347-3489-9ac2-fcaad21cdb73> /usr/lib/system/libsystem_pthread.dylib
       0x19f945000 -        0x19f9c5ff3 libsystem_c.dylib (*) <756cd0d2-3241-3a74-8c59-02632dcee221> /usr/lib/system/libsystem_c.dylib
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???
       0x19f756000 -        0x19f7e0b63 dyld (*) <487cfdeb-9b07-39bf-bfb9-970b61aea2d1> /usr/lib/dyld

External Modification Summary:
  Calls made by other processes targeting this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by all processes on this machine:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0

VM Region Summary:
ReadOnly portion of Libraries: Total=1.3G resident=0K(0%) swapped_out_or_unallocated=1.3G(100%)
Writable regions: Total=1.5G written=0K(0%) resident=0K(0%) swapped_out=0K(0%) unallocated=1.5G(100%)

                                VIRTUAL   REGION 
REGION TYPE                        SIZE    COUNT (non-coalesced) 
===========                     =======  ======= 
Activity Tracing                   256K        1 
Kernel Alloc Once                   32K        1 
MALLOC                           196.2M       21 
MALLOC guard page                   96K        6 
MALLOC_MEDIUM (reserved)         480.0M        4         reserved VM address space (unallocated)
MALLOC_NANO (reserved)           384.0M        1         reserved VM address space (unallocated)
STACK GUARD                       56.3M       17 
Stack                             16.5M       17 
VM_ALLOCATE                         80K        2 
VM_ALLOCATE (reserved)           448.0M        1         reserved VM address space (unallocated)
__AUTH                             572K      132 
__AUTH_CONST                      10.4M      277 
__DATA                            14.6M      436 
__DATA_CONST                      20.4M      422 
__DATA_DIRTY                       678K       97 
__FONT_DATA                        2352        1 
__LINKEDIT                       817.9M      146 
__OBJC_CONST                      1161K      107 
__OBJC_RO                         65.4M        1 
__OBJC_RW                         1986K        1 
__TEXT                           477.3M      437 
dyld private memory                256K        1 
mapped file                       29.1M        3 
shared memory                      624K        7 
===========                     =======  ======= 
TOTAL                              3.0G     2139 
TOTAL, minus reserved VM space     1.7G     2139 



-----------
Full Report
-----------

{"app_name":"QGIS","timestamp":"2023-01-11 11:18:46.00 -0500","app_version":"3.28.2","slice_uuid":"00000000-0000-0000-0000-000000000000","build_version":"3.28.2 (exported)","platform":1,"bundleID":"org.qgis.qgis3","share_with_app_devs":0,"is_first_party":0,"bug_type":"309","os_version":"macOS 13.1 (22C65)","roots_installed":0,"name":"QGIS","incident_id":"7B4402E5-5209-4ABD-83AB-5C9B751BE362"}
{
  "uptime" : 1300000,
  "procRole" : "Background",
  "version" : 2,
  "userID" : 501,
  "deployVersion" : 210,
  "modelCode" : "Mac14,2",
  "coalitionID" : 154187,
  "osVersion" : {
    "train" : "macOS 13.1",
    "build" : "22C65",
    "releaseType" : "User"
  },
  "captureTime" : "2023-01-11 11:18:43.4045 -0500",
  "incident" : "7B4402E5-5209-4ABD-83AB-5C9B751BE362",
  "pid" : 45199,
  "translated" : false,
  "cpuType" : "ARM-64",
  "roots_installed" : 0,
  "bug_type" : "309",
  "procLaunch" : "2023-01-11 11:18:42.3638 -0500",
  "procStartAbsTime" : 31809994362957,
  "procExitAbsTime" : 31810019318087,
  "procName" : "QGIS",
  "procPath" : "\/Volumes\/VOLUME\/*\/QGIS.app\/Contents\/MacOS\/QGIS",
  "bundleInfo" : {"CFBundleShortVersionString":"3.28.2","CFBundleVersion":"3.28.2 (exported)","CFBundleIdentifier":"org.qgis.qgis3"},
  "storeInfo" : {"deviceIdentifierForVendor":"A23FFA76-8BE5-5998-8A5C-853D0111BA12","thirdParty":true},
  "parentProc" : "launchd",
  "parentPid" : 1,
  "coalitionName" : "org.qgis.qgis3",
  "crashReporterKey" : "EFA3F67E-B6A3-CBFF-B0CE-8139B7515F3A",
  "throttleTimeout" : 2147483647,
  "wakeTime" : 47222,
  "sleepWakeUUID" : "C5799FA7-6E4C-4286-B156-47BAA862AF96",
  "sip" : "enabled",
  "exception" : {"codes":"0x0000000000000000, 0x0000000000000000","rawCodes":[0,0],"type":"EXC_CRASH","signal":"SIGABRT"},
  "ktriageinfo" : "VM - pmap_enter retried due to resource shortage\nVM - pmap_enter retried due to resource shortage\nVM - pmap_enter retried due to resource shortage\nVM - pmap_enter retried due to resource shortage\nVM - pmap_enter retried due to resource shortage\n",
  "asi" : {"libsystem_c.dylib":["abort() called"]},
  "extMods" : {"caller":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"system":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"targeted":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"warnings":0},
  "faultingThread" : 0,
  "threads" : [{"triggered":true,"id":33188727,"threadState":{"x":[{"value":0},{"value":0},{"value":0},{"value":0},{"value":268437504},{"value":28},{"value":0},{"value":69632},{"value":2452869853505682629},{"value":2452869855219992133},{"value":1548097},{"value":1002912},{"value":5626658816},{"value":4375575928},{"value":0},{"value":0},{"value":328},{"value":8585922544},{"value":0},{"value":6},{"value":8503868032,"symbolLocation":0,"symbol":"_main_thread"},{"value":259},{"value":8503868256,"symbolLocation":224,"symbol":"_main_thread"},{"value":6973608224,"symbolLocation":0,"symbol":"tlv_get_addr"},{"value":0},{"value":4364798664},{"value":105553159701656},{"value":105553159687104},{"value":0}],"flavor":"ARM_THREAD_STATE64","lr":{"value":6973574380},"cpsr":{"value":1073745920},"fp":{"value":6137713712},"sp":{"value":6137713680},"esr":{"value":1442840704,"description":" Address size fault"},"pc":{"value":6973350320,"matchesCrashFrame":1},"far":{"value":4368399400}},"queue":"com.apple.main-thread","frames":[{"imageOffset":37296,"symbol":"__pthread_kill","symbolLocation":8,"imageIndex":0},{"imageOffset":27884,"symbol":"pthread_kill","symbolLocation":288,"imageIndex":1},{"imageOffset":496328,"symbol":"abort","symbolLocation":180,"imageIndex":2},{"imageOffset":4329244688,"symbol":"myMessageOutput(QtMsgType, QMessageLogContext const&, QString const&)","symbolLocation":1052,"imageIndex":3},{"imageOffset":4365879624,"imageIndex":3},{"imageOffset":4365859376,"imageIndex":3},{"imageOffset":4368777316,"symbol":"QMessageLogger::fatal(char const*, ...) const","symbolLocation":56,"imageIndex":3},{"imageOffset":4360433500,"symbol":"QGuiApplicationPrivate::createPlatformIntegration()","symbolLocation":7296,"imageIndex":3},{"imageOffset":4360433536,"symbol":"QGuiApplicationPrivate::createEventDispatcher()","symbolLocation":36,"imageIndex":3},{"imageOffset":4367762772,"symbol":"QCoreApplicationPrivate::init()","symbolLocation":1472,"imageIndex":3},{"imageOffset":4360409836,"symbol":"QGuiApplicationPrivate::init()","symbolLocation":68,"imageIndex":3},{"imageOffset":4339189244,"symbol":"QApplicationPrivate::init()","symbolLocation":52,"imageIndex":3},{"imageOffset":4339189168,"symbol":"QApplication::QApplication(int&, char**, int)","symbolLocation":164,"imageIndex":3},{"imageOffset":4465021124,"symbol":"QgsApplication::QgsApplication(int&, char**, bool, QString const&, QString const&)","symbolLocation":60,"imageIndex":3},{"imageOffset":4329255772,"symbol":"main","symbolLocation":11012,"imageIndex":3},{"imageOffset":24144,"symbol":"start","symbolLocation":2544,"imageIndex":4}]},{"id":33188842,"frames":[{"imageOffset":7704,"symbol":"start_wqthread","symbolLocation":0,"imageIndex":1}]},{"id":33188843,"frames":[{"imageOffset":7704,"symbol":"start_wqthread","symbolLocation":0,"imageIndex":1}]},{"id":33188844,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4672379700,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188845,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4672379700,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188846,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4672379700,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188847,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4672379700,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188848,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4672379700,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188849,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4672379700,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188850,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4672379700,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188851,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4695137076,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188852,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4695137076,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188853,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4695137076,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188854,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4695137076,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188855,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4695137076,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188856,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4695137076,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]},{"id":33188857,"frames":[{"imageOffset":17764,"symbol":"__psynch_cvwait","symbolLocation":8,"imageIndex":0},{"imageOffset":30264,"symbol":"_pthread_cond_wait","symbolLocation":1232,"imageIndex":1},{"imageOffset":4695137076,"symbol":"blas_thread_server","symbolLocation":360,"imageIndex":3},{"imageOffset":28780,"symbol":"_pthread_start","symbolLocation":148,"imageIndex":1},{"imageOffset":7724,"symbol":"thread_start","symbolLocation":8,"imageIndex":1}]}],
  "usedImages" : [
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6973313024,
    "size" : 233460,
    "uuid" : "aebf397e-e2ef-3a49-be58-23d4558511f6",
    "path" : "\/usr\/lib\/system\/libsystem_kernel.dylib",
    "name" : "libsystem_kernel.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6973546496,
    "size" : 53244,
    "uuid" : "132084c6-c347-3489-9ac2-fcaad21cdb73",
    "path" : "\/usr\/lib\/system\/libsystem_pthread.dylib",
    "name" : "libsystem_pthread.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6972264448,
    "size" : 528372,
    "uuid" : "756cd0d2-3241-3a74-8c59-02632dcee221",
    "path" : "\/usr\/lib\/system\/libsystem_c.dylib",
    "name" : "libsystem_c.dylib"
  },
  {
    "size" : 0,
    "source" : "A",
    "base" : 0,
    "uuid" : "00000000-0000-0000-0000-000000000000"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6970236928,
    "size" : 568164,
    "uuid" : "487cfdeb-9b07-39bf-bfb9-970b61aea2d1",
    "path" : "\/usr\/lib\/dyld",
    "name" : "dyld"
  }
],
  "sharedCache" : {
  "base" : 6969589760,
  "size" : 3434283008,
  "uuid" : "00a1fbb6-43e1-3c11-8483-faf0db659249"
},
  "vmSummary" : "ReadOnly portion of Libraries: Total=1.3G resident=0K(0%) swapped_out_or_unallocated=1.3G(100%)\nWritable regions: Total=1.5G written=0K(0%) resident=0K(0%) swapped_out=0K(0%) unallocated=1.5G(100%)\n\n                                VIRTUAL   REGION \nREGION TYPE                        SIZE    COUNT (non-coalesced) \n===========                     =======  ======= \nActivity Tracing                   256K        1 \nKernel Alloc Once                   32K        1 \nMALLOC                           196.2M       21 \nMALLOC guard page                   96K        6 \nMALLOC_MEDIUM (reserved)         480.0M        4         reserved VM address space (unallocated)\nMALLOC_NANO (reserved)           384.0M        1         reserved VM address space (unallocated)\nSTACK GUARD                       56.3M       17 \nStack                             16.5M       17 \nVM_ALLOCATE                         80K        2 \nVM_ALLOCATE (reserved)           448.0M        1         reserved VM address space (unallocated)\n__AUTH                             572K      132 \n__AUTH_CONST                      10.4M      277 \n__DATA                            14.6M      436 \n__DATA_CONST                      20.4M      422 \n__DATA_DIRTY                       678K       97 \n__FONT_DATA                        2352        1 \n__LINKEDIT                       817.9M      146 \n__OBJC_CONST                      1161K      107 \n__OBJC_RO                         65.4M        1 \n__OBJC_RW                         1986K        1 \n__TEXT                           477.3M      437 \ndyld private memory                256K        1 \nmapped file                       29.1M        3 \nshared memory                      624K        7 \n===========                     =======  ======= \nTOTAL                              3.0G     2139 \nTOTAL, minus reserved VM space     1.7G     2139 \n",
  "legacyInfo" : {
  "threadTriggered" : {
    "queue" : "com.apple.main-thread"
  }
},
  "trialInfo" : {
  "rollouts" : [
    {
      "rolloutId" : "60da5e84ab0ca017dace9abf",
      "factorPackIds" : {

      },
      "deploymentId" : 240000008
    },
    {
      "rolloutId" : "5fb4245a1bbfe8005e33a1e1",
      "factorPackIds" : {

      },
      "deploymentId" : 240000021
    }
  ],
  "experiments" : [

  ]
}
}

Model: Mac14,2, BootROM 8419.60.44, proc 8:4:4 processors, 24 GB, SMC 
Graphics: Apple M2, Apple M2, Built-In
...
```
