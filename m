From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Sat, 11 Sep 2021 13:29:06 +0000
Message-ID: <137003.c917407881@nixpkgs.nixlore.dev>
In-Reply-To: <137003@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#issuecomment-917407881
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While fiddling with the module, I noticed this exception occur:
```
Sep 11 15:08:58 yunix jigasi-start[1859763]: java.lang.UnsatisfiedLinkError: Directory separator should not appear in library name: /tmp/jna--116
0142225/jna500083100422037839.tmp                                                                                                                
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at java.base/java.lang.Runtime.loadLibrary0(Runtime.java:827)                               
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at java.base/java.lang.System.loadLibrary(System.java:1873)                                 
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at org.jitsi.utils.JNIUtils.loadNativeInClassloader(JNIUtils.java:137)                      
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at org.jitsi.utils.JNIUtils.loadLibrary(JNIUtils.java:86)                                   
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at org.jitsi.utils.JNIUtils.loadLibrary(JNIUtils.java:45)                                   
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at net.java.sip.communicator.impl.sysactivity.SystemActivityNotifications.<clinit>(SystemAct
ivityNotifications.java:125)                                                                                                                     
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at net.java.sip.communicator.impl.sysactivity.SystemActivityNotificationsServiceImpl.isSuppo
rted(SystemActivityNotificationsServiceImpl.java:606)                                                                                            
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at net.java.sip.communicator.impl.sysactivity.SystemActivityNotificationsServiceImpl.start(S
ystemActivityNotificationsServiceImpl.java:143)                                                                                                  
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at net.java.sip.communicator.impl.sysactivity.SysActivityActivator.start(SysActivityActivato
r.java:70)                                                                                                                                       
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at org.jitsi.impl.osgi.framework.BundleImpl.start(BundleImpl.java:307)                      
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at org.jitsi.impl.osgi.framework.launch.FrameworkImpl.startLevelChanged(FrameworkImpl.java:4
72)                                                                                                                                              
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at org.jitsi.impl.osgi.framework.startlevel.FrameworkStartLevelImpl$Command.run(FrameworkSta
rtLevelImpl.java:137)                                                                                                                            
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at org.jitsi.impl.osgi.framework.AsyncExecutor.runInThread(AsyncExecutor.java:122)          
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at org.jitsi.impl.osgi.framework.AsyncExecutor.access$000(AsyncExecutor.java:28)            
Sep 11 15:08:58 yunix jigasi-start[1859763]:         at org.jitsi.impl.osgi.framework.AsyncExecutor$1.run(AsyncExecutor.java:231)
```
No idea how to fix this yet.
