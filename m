From: "davidsierradz" <davidsierradz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox: segmentation fault (core dumped)
Date: Wed, 15 Mar 2023 17:01:13 +0000
Message-ID: <221346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221346
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to start any virtual machine, in the UI appears the following error:
```
VM Name: Windows 10

The VM session was aborted.
Result Code:
NS_ERROR_FAILURE (0X80004005)
Component:
SessionMachine
Interface:
ISession {c0447716-ff5a-4795-b57a-ecd5fffa18a4}
```
On the Journal logs:

  Click me```
  kernel: vboxdrv: 0000000000000000 VMMR0.r0
kernel: vboxdrv: 0000000000000000 VBoxDDR0.r0
systemd-coredump[5058]: [🡕] Process 4960 (VirtualBoxVM) of user 1000 dumped core.

            Module VDPluginCrypt.so without build-id.
            Module VBoxGuestPropSvc.so without build-id.
            Module VBoxGuestControlSvc.so without build-id.
            Module VBoxSharedFolders.so without build-id.
            Module VBoxUsbWebcamR3.so without build-id.
            Module VBoxUsbCardReaderR3.so without build-id.
            Module VBoxNvmeR3.so without build-id.
            Module VBoxHostWebcam.so without build-id.
            Module VBoxDD2.so without build-id.
            Module VBoxDD.so without build-id.
            Module VBoxDragAndDropSvc.so without build-id.
            Module libXt.so.6 without build-id.
            Module VBoxSharedClipboard.so without build-id.
            Module libQt5Svg.so.5 without build-id.
            Module libqsvg.so without build-id.
            Module libqjpeg.so without build-id.
            Module libqico.so without build-id.
            Module libqgif.so without build-id.
            Module VBoxPuelMainVM.so without build-id.
            Module VBoxSVCM.so without build-id.
            Module libvpx.so.7 without build-id.
            Module VBoxC.so without build-id.
            Module VBoxVMM.so without build-id.
            Module VBoxDDU.so without build-id.
            Module VBoxXPCOMIPCC.so without build-id.
            Module libxcb-glx.so.0 without build-id.
            Module libqxcb-glx-integration.so without build-id.
            Module adwaita.so without build-id.
            Module libcomposeplatforminputcontextplugin.so without build-id.
            Module libpcre.so.1 without build-id.
            Module libdatrie.so.1 without build-id.
            Module libjson-glib-1.0.so.0 without build-id.
            Module libatspi.so.0 without build-id.
            Module libffi.so.8 without build-id.
            Module libselinux.so.1 without build-id.
            Module libjpeg.so.62 without build-id.
            Module libEGL.so.1 without build-id.
            Module libthai.so.0 without build-id.
            Module libXinerama.so.1 without build-id.
            Module libXrandr.so.2 without build-id.
            Module libXcomposite.so.1 without build-id.
            Module libXdamage.so.1 without build-id.
            Module libtracker-sparql-3.0.so.0 without build-id.
            Module libatk-bridge-2.0.so.0 without build-id.
            Module libXi.so.6 without build-id.
            Module libepoxy.so.0 without build-id.
            Module libfribidi.so.0 without build-id.
            Module libpangoft2-1.0.so.0 without build-id.
            Module libadwaitaqtpriv.so.1 without build-id.
            Module libatk-1.0.so.0 without build-id.
            Module libpango-1.0.so.0 without build-id.
            Module libpangocairo-1.0.so.0 without build-id.
            Module libadwaitaqt.so.1 without build-id.
            Module libqgnomeplatform.so without build-id.
            Module libqgnomeplatformtheme.so without build-id.
            Module libXfixes.so.3 without build-id.
            Module libXrender.so.1 without build-id.
            Module libXcursor.so.1 without build-id.
            Module libxcb-util.so.1 without build-id.
            Module libexpat.so.1 without build-id.
            Module libxkbcommon.so.0 without build-id.
            Module libxkbcommon-x11.so.0 without build-id.
            Module libICE.so.6 without build-id.
            Module libSM.so.6 without build-id.
            Module libxcb-xinput.so.0 without build-id.
            Module libxcb-xkb.so.1 without build-id.
            Module libxcb-xinerama.so.0 without build-id.
            Module libxcb-xfixes.so.0 without build-id.
            Module libxcb-sync.so.1 without build-id.
            Module libxcb-shape.so.0 without build-id.
            Module libxcb-render.so.0 without build-id.
            Module libxcb-render-util.so.0 without build-id.
            Module libxcb-randr.so.0 without build-id.
            Module libxcb-keysyms.so.1 without build-id.
            Module libxcb-shm.so.0 without build-id.
            Module libxcb-image.so.0 without build-id.
            Module libxcb-icccm.so.4 without build-id.
            Module libX11-xcb.so.1 without build-id.
            Module libfontconfig.so.1 without build-id.
            Module libQt5XcbQpa.so.5 without build-id.
            Module libqxcb.so without build-id.
            Module libcap.so.2 without build-id.
            Module libbz2.so.1 without build-id.
            Module libsystemd.so.0 without build-id.
            Module libgraphite2.so.3 without build-id.
            Module libfreetype.so.6 without build-id.
            Module libGLdispatch.so.0 without build-id.
            Module libXext.so.6 without build-id.
            Module libGLX.so.0 without build-id.
            Module libpcre2-8.so.0 without build-id.
            Module libQt5Network.so.5 without build-id.
            Module libQt5Sql.so.5 without build-id.
            Module libdbus-1.so.3 without build-id.
            Module libharfbuzz.so.0 without build-id.
            Module libpng16.so.16 without build-id.
            Module libGL.so.1 without build-id.
            Module libpcre2-16.so.0 without build-id.
            Module libicudata.so.72 without build-id.
            Module libicuuc.so.72 without build-id.
            Module libicui18n.so.72 without build-id.
            Module libQt5Help.so.5 without build-id.
            Module libQt5Xml.so.5 without build-id.
            Module libQt5DBus.so.5 without build-id.
            Module libQt5X11Extras.so.5 without build-id.
            Module VBoxKeyboard.so without build-id.
            Module libXdmcp.so.6 without build-id.
            Module libXau.so.6 without build-id.
            Module libQt5PrintSupport.so.5 without build-id.
            Module libQt5Widgets.so.5 without build-id.
            Module libQt5Gui.so.5 without build-id.
            Module libQt5Core.so.5 without build-id.
            Module VBoxXPCOM.so without build-id.
            Module libX11.so.6 without build-id.
            Module UICommon.so without build-id.
            Module libxcb.so.1 without build-id.
            Module VirtualBoxVM.so without build-id.
            Module libbrotlicommon.so.1 without build-id.
            Module libkeyutils.so.1 without build-id.
            Module libkrb5support.so.0 without build-id.
            Module libcom_err.so.3 without build-id.
            Module libk5crypto.so.3 without build-id.
            Module libkrb5.so.3 without build-id.
            Module libunistring.so.2 without build-id.
            Module libbrotlidec.so.1 without build-id.
            Module libzstd.so.1 without build-id.
            Module libgssapi_krb5.so.2 without build-id.
            Module libssh2.so.1 without build-id.
            Module libidn2.so.0 without build-id.
            Module libnghttp2.so.14 without build-id.
            Module libgcc_s.so.1 without build-id.
            Module libstdc++.so.6 without build-id.
            Module libxml2.so.2 without build-id.
            Module libz.so.1 without build-id.
            Module VBoxRT.so without build-id.
            Module VirtualBoxVM without build-id.
            Stack trace of thread 5029:
            #0  0x00007f9db4836530 n/a (n/a + 0x0)
            #1  0x00007f9d927ba6c6 _ZL32drvAudioDevicesEnumerateInternalP8DRVAUDIObP16PDMAUDIOHOSTENUM (VBoxDD.so + 0x1ba6c6)
            #2  0x00007f9d927bb078 _ZL16drvAudioHostInitP8DRVAUDIO (VBoxDD.so + 0x1bb078)
            #3  0x00007f9d927bb25f _ZL24drvAudioDoAttachInternalP9PDMDRVINSP8DRVAUDIOj (VBoxDD.so + 0x1bb25f)
            #4  0x00007f9d927bbf2b _ZL17drvAudioConstructP9PDMDRVINSP8CFGMNODEj (VBoxDD.so + 0x1bbf2b)
            #5  0x00007f9dfd11086e pdmR3DrvInstantiate (VBoxVMM.so + 0x11086e)
            #6  0x00007f9d9279fe4f _ZL19hdaR3AttachInternalP11PDMDEVINSR3P8HDASTATEP10HDASTATER3jPP9HDADRIVER (VBoxDD.so + 0x19fe4f)
            #7  0x00007f9d927a3466 _ZL14hdaR3ConstructP11PDMDEVINSR3iP8CFGMNODE (VBoxDD.so + 0x1a3466)
            #8  0x00007f9dfd105564 pdmR3DevInit (VBoxVMM.so + 0x105564)
            #9  0x00007f9dfd0fe17e PDMR3Init (VBoxVMM.so + 0xfe17e)
            #10 0x00007f9dfd156b26 _ZL11vmR3CreateUP3UVMjPFiS0_P2VMPK11VMMR3VTABLEPvES6_ (VBoxVMM.so + 0x156b26)
            #11 0x00007f9dfd15abfb _ZL17vmR3ReqProcessOneP5VMREQ (VBoxVMM.so + 0x15abfb)
            #12 0x00007f9dfd15bab2 VMR3ReqProcessU (VBoxVMM.so + 0x15bab2)
            #13 0x00007f9dfd159c3f _Z25vmR3EmulationThreadWithIdP11RTTHREADINTP6UVMCPUj (VBoxVMM.so + 0x159c3f)
            #14 0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #15 0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #16 0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #17 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 4964:
            #0  0x00007f9e1e702759 __poll (libc.so.6 + 0x102759)
            #1  0x00007f9e1d472d12 _xcb_conn_wait (libxcb.so.1 + 0xdd12)
            #2  0x00007f9e1d474fea xcb_wait_for_event (libxcb.so.1 + 0xffea)
            #3  0x00007f9e04c341f0 n/a (libQt5XcbQpa.so.5 + 0x691f0)
            #4  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #5  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #6  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 4971:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e438a62 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x238a62)
            #3  0x00007f9e1e383d92 RTReqQueueProcess (VBoxRT.so + 0x183d92)
            #4  0x00007f9e1e436d2e _ZL32rtThreadPosixPriorityProxyThreadP11RTTHREADINTPv (VBoxRT.so + 0x236d2e)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 4963:
            #0  0x00007f9e1e702759 __poll (libc.so.6 + 0x102759)
            #1  0x00007f9e0c28d80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
            #2  0x00007f9e0c28d92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
            #3  0x00007f9e0cb23f66 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x323f66)
            #4  0x00007f9e0cac9fc3 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9fc3)
            #5  0x00007f9e0c8d4287 _ZN7QThread4execEv (libQt5Core.so.5 + 0xd4287)
            #6  0x00007f9e0ce594b7 n/a (libQt5DBus.so.5 + 0x194b7)
            #7  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #8  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #9  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 4960:
            #0  0x00007f9e1e702759 __poll (libc.so.6 + 0x102759)
            #1  0x00007f9e0c28d80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
            #2  0x00007f9e0c28d92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
            #3  0x00007f9e0cb23f66 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x323f66)
            #4  0x00007f9e0cac9fc3 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9fc3)
            #5  0x00007f9e0d277731 _ZN8QIDialog7executeEbb (UICommon.so + 0x277731)
            #6  0x00007f9e0d4da185 _ZN16UIProgressDialog3runEi (UICommon.so + 0x4da185)
            #7  0x00007f9e0d338f3c _ZN15UIMessageCenter23showModalProgressDialogER9CProgressRK7QStringS4_P7QWidgeti (UICommon.so + 0x338f3c)
            #8  0x00007f9e0ed5ac30 _ZN9UISession7powerUpEv (VirtualBoxVM.so + 0x98c30)
            #9  0x00007f9e0ed5f0d7 _ZN9UISession10initializeEv (VirtualBoxVM.so + 0x9d0d7)
            #10 0x00007f9e0ed35f1b _ZN9UIMachine6createEv (VirtualBoxVM.so + 0x73f1b)
            #11 0x00007f9e0ed184ec _ZN9UIStarter10sltStartUIEv (VirtualBoxVM.so + 0x564ec)
            #12 0x00007f9e0caf7b70 _ZN7QObject5eventEP6QEvent (libQt5Core.so.5 + 0x2f7b70)
            #13 0x00007f9e07170ffe _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x170ffe)
            #14 0x00007f9e0cacb5c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x2cb5c8)
            #15 0x00007f9e0cace601 _ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData (libQt5Core.so.5 + 0x2ce601)
            #16 0x00007f9e0cb248a3 n/a (libQt5Core.so.5 + 0x3248a3)
            #17 0x00007f9e0c28d609 g_main_context_dispatch (libglib-2.0.so.0 + 0x58609)
            #18 0x00007f9e0c28d898 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x58898)
            #19 0x00007f9e0c28d92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
            #20 0x00007f9e0cb23f66 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x323f66)
            #21 0x00007f9e0cac9fc3 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9fc3)
            #22 0x00007f9e0cad24c6 _ZN16QCoreApplication4execEv (libQt5Core.so.5 + 0x2d24c6)
            #23 0x00007f9e0ed17f68 TrustedMain (VirtualBoxVM.so + 0x55f68)
            #24 0x00007f9e1e62924e __libc_start_call_main (libc.so.6 + 0x2924e)
            #25 0x00007f9e1e629309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
            #26 0x0000000000402535 _start (VirtualBoxVM + 0x2535)

            Stack trace of thread 4972:
            #0  0x00007f9e1e702759 __poll (libc.so.6 + 0x102759)
            #1  0x00007f9e0cf8a692 _pr_poll_with_poll (VBoxXPCOM.so + 0xb8692)
            #2  0x00007f9dfe4fefe6 _ZL10ConnThreadPv (VBoxXPCOMIPCC.so + 0x1afe6)
            #3  0x00007f9e0cf87a40 _pt_iprt_root (VBoxXPCOM.so + 0xb5a40)
            #4  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #5  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #6  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #7  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 4973:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e0cf88f0b VBoxNsprPR_WaitCondVar (VBoxXPCOM.so + 0xb6f0b)
            #3  0x00007f9e0cf891c3 VBoxNsprPR_Wait (VBoxXPCOM.so + 0xb71c3)
            #4  0x00007f9dfe4fb67d _ZN14DConnectWorker3RunEv (VBoxXPCOMIPCC.so + 0x1767d)
            #5  0x00007f9e0cf751e8 _ZN8nsThread4MainEPv (VBoxXPCOM.so + 0xa31e8)
            #6  0x00007f9e0cf87a40 _pt_iprt_root (VBoxXPCOM.so + 0xb5a40)
            #7  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #8  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #9  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #10 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 4965:
            #0  0x00007f9e1e702759 __poll (libc.so.6 + 0x102759)
            #1  0x00007f9e0c28d80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
            #2  0x00007f9e0c28d92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
            #3  0x00007f9e0c28d971 glib_worker_main (libglib-2.0.so.0 + 0x58971)
            #4  0x00007f9e0c2b7e3d g_thread_proxy (libglib-2.0.so.0 + 0x82e3d)
            #5  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #6  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 4997:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e1e438c38 _ZL24rtSemEventPosixWaitTimedP18RTSEMEVENTINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x238c38)
            #3  0x00007f9dfcb8b8b8 _ZN16VirtualBoxClient16SVCWatcherThreadEP11RTTHREADINTPv (VBoxC.so + 0x18b8b8)
            #4  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #5  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #6  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #7  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 4999:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e0cf889e1 pt_TimedWait (VBoxXPCOM.so + 0xb69e1)
            #3  0x00007f9e0cf88e94 VBoxNsprPR_WaitCondVar (VBoxXPCOM.so + 0xb6e94)
            #4  0x00007f9e0cf891c3 VBoxNsprPR_Wait (VBoxXPCOM.so + 0xb71c3)
            #5  0x00007f9dfe4f1daa _ZL10WaitTargetRK4nsIDjPP10ipcMessagePFjPvP13ipcTargetDataPKS2_ES5_ (VBoxXPCOMIPCC.so + 0xddaa)
            #6  0x00007f9dfe4f24e4 _Z15IPC_WaitMessagejRK4nsIDP19ipcIMessageObserverS3_j (VBoxXPCOMIPCC.so + 0xe4e4)
            #7  0x00007f9dfe4f8f5a _ZN12DConnectStub10CallMethodEtPK15nsXPTMethodInfoP17nsXPTCMiniVariant (VBoxXPCOMIPCC.so + 0x14f5a)
            #8  0x00007f9e0cf83d1c PrepareAndDispatch (VBoxXPCOM.so + 0xb1d1c)
            #9  0x00007f9e0cf831eb SharedStub (VBoxXPCOM.so + 0xb11eb)
            #10 0x00007f9e0d577a9f _ZN12CEventSource8GetEventERK14CEventListeneri (UICommon.so + 0x577a9f)
            #11 0x00007f9e0d329e25 _ZN26UIMainEventListeningThread3runEv (UICommon.so + 0x329e25)
            #12 0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #13 0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #14 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 4998:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e1e438c38 _ZL24rtSemEventPosixWaitTimedP18RTSEMEVENTINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x238c38)
            #3  0x00007f9dfcaebbe5 _ZN14ListenerRecord7dequeueEPP6IEventiRN4util12AutoLockBaseE (VBoxC.so + 0xebbe5)
            #4  0x00007f9dfcaebe1c _ZN11EventSource8getEventERK6ComPtrI14IEventListenerEiRS0_I6IEventE (VBoxC.so + 0xebe1c)
            #5  0x00007f9dfcc6e814 _ZN15EventSourceWrap8GetEventEP14IEventListeneriPP6IEvent (VBoxC.so + 0x26e814)
            #6  0x00007f9e0d577a9f _ZN12CEventSource8GetEventERK14CEventListeneri (UICommon.so + 0x577a9f)
            #7  0x00007f9e0d329e25 _ZN26UIMainEventListeningThread3runEv (UICommon.so + 0x329e25)
            #8  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #9  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #10 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5004:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e1e438c38 _ZL24rtSemEventPosixWaitTimedP18RTSEMEVENTINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x238c38)
            #3  0x00007f9dfcaebbe5 _ZN14ListenerRecord7dequeueEPP6IEventiRN4util12AutoLockBaseE (VBoxC.so + 0xebbe5)
            #4  0x00007f9dfcaebe1c _ZN11EventSource8getEventERK6ComPtrI14IEventListenerEiRS0_I6IEventE (VBoxC.so + 0xebe1c)
            #5  0x00007f9dfcc6e814 _ZN15EventSourceWrap8GetEventEP14IEventListeneriPP6IEvent (VBoxC.so + 0x26e814)
            #6  0x00007f9e0d577a9f _ZN12CEventSource8GetEventERK14CEventListeneri (UICommon.so + 0x577a9f)
            #7  0x00007f9e0d329e25 _ZN26UIMainEventListeningThread3runEv (UICommon.so + 0x329e25)
            #8  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #9  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #10 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5031:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e1e438c38 _ZL24rtSemEventPosixWaitTimedP18RTSEMEVENTINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x238c38)
            #3  0x00007f9dfd1590a0 _ZL17vmR3BootstrapWaitP6UVMCPU (VBoxVMM.so + 0x1590a0)
            #4  0x00007f9dfd159e39 _Z25vmR3EmulationThreadWithIdP11RTTHREADINTP6UVMCPUj (VBoxVMM.so + 0x159e39)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5032:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e1e438c38 _ZL24rtSemEventPosixWaitTimedP18RTSEMEVENTINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x238c38)
            #3  0x00007f9dfd1590a0 _ZL17vmR3BootstrapWaitP6UVMCPU (VBoxVMM.so + 0x1590a0)
            #4  0x00007f9dfd159e39 _Z25vmR3EmulationThreadWithIdP11RTTHREADINTP6UVMCPUj (VBoxVMM.so + 0x159e39)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5045:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e438a62 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x238a62)
            #3  0x00007f9dfcc66916 _ZN10HGCMThread6MsgGetEPP11HGCMMsgCore (VBoxC.so + 0x266916)
            #4  0x00007f9dfcc66ee3 _Z10hgcmMsgGetP10HGCMThreadPP11HGCMMsgCore (VBoxC.so + 0x266ee3)
            #5  0x00007f9dfcc67e0d _Z17hgcmServiceThreadP10HGCMThreadPv (VBoxC.so + 0x267e0d)
            #6  0x00007f9dfcc661ff _ZL20hgcmWorkerThreadFuncP11RTTHREADINTPv (VBoxC.so + 0x2661ff)
            #7  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #8  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #9  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #10 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5001:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e0cf889e1 pt_TimedWait (VBoxXPCOM.so + 0xb69e1)
            #3  0x00007f9e0cf88e94 VBoxNsprPR_WaitCondVar (VBoxXPCOM.so + 0xb6e94)
            #4  0x00007f9e0cf891c3 VBoxNsprPR_Wait (VBoxXPCOM.so + 0xb71c3)
            #5  0x00007f9dfe4f1daa _ZL10WaitTargetRK4nsIDjPP10ipcMessagePFjPvP13ipcTargetDataPKS2_ES5_ (VBoxXPCOMIPCC.so + 0xddaa)
            #6  0x00007f9dfe4f24e4 _Z15IPC_WaitMessagejRK4nsIDP19ipcIMessageObserverS3_j (VBoxXPCOMIPCC.so + 0xe4e4)
            #7  0x00007f9dfe4f8f5a _ZN12DConnectStub10CallMethodEtPK15nsXPTMethodInfoP17nsXPTCMiniVariant (VBoxXPCOMIPCC.so + 0x14f5a)
            #8  0x00007f9e0cf83d1c PrepareAndDispatch (VBoxXPCOM.so + 0xb1d1c)
            #9  0x00007f9e0cf831eb SharedStub (VBoxXPCOM.so + 0xb11eb)
            #10 0x00007f9e0d577a9f _ZN12CEventSource8GetEventERK14CEventListeneri (UICommon.so + 0x577a9f)
            #11 0x00007f9e0d329e25 _ZN26UIMainEventListeningThread3runEv (UICommon.so + 0x329e25)
            #12 0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #13 0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #14 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5041:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e438a62 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x238a62)
            #3  0x00007f9dfcc66916 _ZN10HGCMThread6MsgGetEPP11HGCMMsgCore (VBoxC.so + 0x266916)
            #4  0x00007f9dfcc66ee3 _Z10hgcmMsgGetP10HGCMThreadPP11HGCMMsgCore (VBoxC.so + 0x266ee3)
            #5  0x00007f9dfcc67e0d _Z17hgcmServiceThreadP10HGCMThreadPv (VBoxC.so + 0x267e0d)
            #6  0x00007f9dfcc661ff _ZL20hgcmWorkerThreadFuncP11RTTHREADINTPv (VBoxC.so + 0x2661ff)
            #7  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #8  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #9  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #10 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5037:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e0c8db49c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb49c)
            #3  0x00007f9e0c8d8a65 n/a (libQt5Core.so.5 + 0xd8a65)
            #4  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #5  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #6  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5028:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e438a62 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x238a62)
            #3  0x00007f9dfcc66916 _ZN10HGCMThread6MsgGetEPP11HGCMMsgCore (VBoxC.so + 0x266916)
            #4  0x00007f9dfcc66ee3 _Z10hgcmMsgGetP10HGCMThreadPP11HGCMMsgCore (VBoxC.so + 0x266ee3)
            #5  0x00007f9dfcc6a0cc _ZL10hgcmThreadP10HGCMThreadPv (VBoxC.so + 0x26a0cc)
            #6  0x00007f9dfcc661ff _ZL20hgcmWorkerThreadFuncP11RTTHREADINTPv (VBoxC.so + 0x2661ff)
            #7  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #8  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #9  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #10 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5027:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e438a62 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x238a62)
            #3  0x00007f9dfd15adf3 VMR3ReqWait (VBoxVMM.so + 0x15adf3)
            #4  0x00007f9dfd15b278 VMR3ReqCallVU (VBoxVMM.so + 0x15b278)
            #5  0x00007f9dfd15ba3d VMR3ReqCallU (VBoxVMM.so + 0x15ba3d)
            #6  0x00007f9dfd157689 VMR3Create (VBoxVMM.so + 0x157689)
            #7  0x00007f9dfcb38ca1 _ZN7Console19i_powerUpThreadTaskEP13VMPowerUpTask (VBoxC.so + 0x138ca1)
            #8  0x00007f9dfcafca1a _ZN10ThreadTask21taskHandlerThreadProcEP11RTTHREADINTPv (VBoxC.so + 0xfca1a)
            #9  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #10 0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #11 0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #12 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5014:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e0c8db49c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb49c)
            #3  0x00007f9e0c8db596 _ZN14QWaitCondition4waitEP6QMutexm (libQt5Core.so.5 + 0xdb596)
            #4  0x00007f9e0d34c102 _ZN12UIThreadPool11dequeueTaskEP14UIThreadWorker (UICommon.so + 0x34c102)
            #5  0x00007f9e0d34c511 _ZN14UIThreadWorker3runEv (UICommon.so + 0x34c511)
            #6  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5039:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e0c8db49c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb49c)
            #3  0x00007f9e0c8d8a65 n/a (libQt5Core.so.5 + 0xd8a65)
            #4  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #5  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #6  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5034:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e0c8db49c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb49c)
            #3  0x00007f9e0c8d8a65 n/a (libQt5Core.so.5 + 0xd8a65)
            #4  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #5  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #6  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5035:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e0c8db49c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb49c)
            #3  0x00007f9e0c8d8a65 n/a (libQt5Core.so.5 + 0xd8a65)
            #4  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #5  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #6  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5052:
            #0  0x00007f9e1e7042e1 ioctl (libc.so.6 + 0x1042e1)
            #1  0x00007f9e1e45286d suplibOsIOCtl (VBoxRT.so + 0x25286d)
            #2  0x00007f9e1e44c5f2 SUPSemEventWaitNoResume (VBoxRT.so + 0x24c5f2)
            #3  0x00007f9dfd11556b _ZL15pdmR3TaskThreadP11RTTHREADINTPv (VBoxVMM.so + 0x11556b)
            #4  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #5  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #6  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #7  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5047:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e438a62 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x238a62)
            #3  0x00007f9dfcc66916 _ZN10HGCMThread6MsgGetEPP11HGCMMsgCore (VBoxC.so + 0x266916)
            #4  0x00007f9dfcc66ee3 _Z10hgcmMsgGetP10HGCMThreadPP11HGCMMsgCore (VBoxC.so + 0x266ee3)
            #5  0x00007f9dfcc67e0d _Z17hgcmServiceThreadP10HGCMThreadPv (VBoxC.so + 0x267e0d)
            #6  0x00007f9dfcc661ff _ZL20hgcmWorkerThreadFuncP11RTTHREADINTPv (VBoxC.so + 0x2661ff)
            #7  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #8  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #9  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #10 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5048:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e438a62 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x238a62)
            #3  0x00007f9e1e383d92 RTReqQueueProcess (VBoxRT.so + 0x183d92)
            #4  0x00007f9dfd5c7691 _ZN9guestProp7Service16threadNotifyHostEP11RTTHREADINTPv (VBoxGuestPropSvc.so + 0x2691)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5040:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e1e438c38 _ZL24rtSemEventPosixWaitTimedP18RTSEMEVENTINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x238c38)
            #3  0x00007f9dfcaebbe5 _ZN14ListenerRecord7dequeueEPP6IEventiRN4util12AutoLockBaseE (VBoxC.so + 0xebbe5)
            #4  0x00007f9dfcaebe1c _ZN11EventSource8getEventERK6ComPtrI14IEventListenerEiRS0_I6IEventE (VBoxC.so + 0xebe1c)
            #5  0x00007f9dfcc6e814 _ZN15EventSourceWrap8GetEventEP14IEventListeneriPP6IEvent (VBoxC.so + 0x26e814)
            #6  0x00007f9e0d577a9f _ZN12CEventSource8GetEventERK14CEventListeneri (UICommon.so + 0x577a9f)
            #7  0x00007f9e0d329e25 _ZN26UIMainEventListeningThread3runEv (UICommon.so + 0x329e25)
            #8  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #9  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #10 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5030:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e1e438c38 _ZL24rtSemEventPosixWaitTimedP18RTSEMEVENTINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x238c38)
            #3  0x00007f9dfd1590a0 _ZL17vmR3BootstrapWaitP6UVMCPU (VBoxVMM.so + 0x1590a0)
            #4  0x00007f9dfd159e39 _Z25vmR3EmulationThreadWithIdP11RTTHREADINTP6UVMCPUj (VBoxVMM.so + 0x159e39)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5038:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e0c8db49c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb49c)
            #3  0x00007f9e0c8d8a65 n/a (libQt5Core.so.5 + 0xd8a65)
            #4  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #5  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #6  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5050:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e438a62 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x238a62)
            #3  0x00007f9dfd281e8a pdmacFileAioMgrNormal (VBoxVMM.so + 0x281e8a)
            #4  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #5  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #6  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #7  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5051:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e4393fa _ZL34rtSemEventMultiPosixWaitIndefiniteP23RTSEMEVENTMULTIINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x2393fa)
            #3  0x00007f9dfd116d5d PDMR3ThreadIAmSuspending (VBoxVMM.so + 0x116d5d)
            #4  0x00007f9dfd116e7a _ZL15pdmR3ThreadMainP11RTTHREADINTPv (VBoxVMM.so + 0x116e7a)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5056:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e4393fa _ZL34rtSemEventMultiPosixWaitIndefiniteP23RTSEMEVENTMULTIINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x2393fa)
            #3  0x00007f9dfd116d5d PDMR3ThreadIAmSuspending (VBoxVMM.so + 0x116d5d)
            #4  0x00007f9dfd116e7a _ZL15pdmR3ThreadMainP11RTTHREADINTPv (VBoxVMM.so + 0x116e7a)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5049:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e4393fa _ZL34rtSemEventMultiPosixWaitIndefiniteP23RTSEMEVENTMULTIINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x2393fa)
            #3  0x00007f9dfd116d5d PDMR3ThreadIAmSuspending (VBoxVMM.so + 0x116d5d)
            #4  0x00007f9dfd116e7a _ZL15pdmR3ThreadMainP11RTTHREADINTPv (VBoxVMM.so + 0x116e7a)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5042:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e438a62 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x238a62)
            #3  0x00007f9dfcc66916 _ZN10HGCMThread6MsgGetEPP11HGCMMsgCore (VBoxC.so + 0x266916)
            #4  0x00007f9dfcc66ee3 _Z10hgcmMsgGetP10HGCMThreadPP11HGCMMsgCore (VBoxC.so + 0x266ee3)
            #5  0x00007f9dfcc67e0d _Z17hgcmServiceThreadP10HGCMThreadPv (VBoxC.so + 0x267e0d)
            #6  0x00007f9dfcc661ff _ZL20hgcmWorkerThreadFuncP11RTTHREADINTPv (VBoxC.so + 0x2661ff)
            #7  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #8  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #9  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #10 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5054:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e4393fa _ZL34rtSemEventMultiPosixWaitIndefiniteP23RTSEMEVENTMULTIINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x2393fa)
            #3  0x00007f9dfd116d5d PDMR3ThreadIAmSuspending (VBoxVMM.so + 0x116d5d)
            #4  0x00007f9dfd116e7a _ZL15pdmR3ThreadMainP11RTTHREADINTPv (VBoxVMM.so + 0x116e7a)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5033:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e0c8db49c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb49c)
            #3  0x00007f9e0c8d8a65 n/a (libQt5Core.so.5 + 0xd8a65)
            #4  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #5  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #6  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5055:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e4393fa _ZL34rtSemEventMultiPosixWaitIndefiniteP23RTSEMEVENTMULTIINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x2393fa)
            #3  0x00007f9dfd116d5d PDMR3ThreadIAmSuspending (VBoxVMM.so + 0x116d5d)
            #4  0x00007f9dfd116e7a _ZL15pdmR3ThreadMainP11RTTHREADINTPv (VBoxVMM.so + 0x116e7a)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5053:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e4393fa _ZL34rtSemEventMultiPosixWaitIndefiniteP23RTSEMEVENTMULTIINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x2393fa)
            #3  0x00007f9dfd116d5d PDMR3ThreadIAmSuspending (VBoxVMM.so + 0x116d5d)
            #4  0x00007f9dfd116e7a _ZL15pdmR3ThreadMainP11RTTHREADINTPv (VBoxVMM.so + 0x116e7a)
            #5  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #6  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #7  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #8  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5043:
            #0  0x00007f9e1e63e85c __sigtimedwait (libc.so.6 + 0x3e85c)
            #1  0x00007f9e1e437818 _ZL13rttimerThreadP11RTTHREADINTPv (VBoxRT.so + 0x237818)
            #2  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #3  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #4  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #5  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5046:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
            #2  0x00007f9e1e438a62 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.constprop.0 (VBoxRT.so + 0x238a62)
            #3  0x00007f9dfcc66916 _ZN10HGCMThread6MsgGetEPP11HGCMMsgCore (VBoxC.so + 0x266916)
            #4  0x00007f9dfcc66ee3 _Z10hgcmMsgGetP10HGCMThreadPP11HGCMMsgCore (VBoxC.so + 0x266ee3)
            #5  0x00007f9dfcc67e0d _Z17hgcmServiceThreadP10HGCMThreadPv (VBoxC.so + 0x267e0d)
            #6  0x00007f9dfcc661ff _ZL20hgcmWorkerThreadFuncP11RTTHREADINTPv (VBoxC.so + 0x2661ff)
            #7  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #8  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #9  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #10 0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5044:
            #0  0x00007f9e1e7042e1 ioctl (libc.so.6 + 0x1042e1)
            #1  0x00007f9e1e45286d suplibOsIOCtl (VBoxRT.so + 0x25286d)
            #2  0x00007f9e1e44fca3 SUPR3CallVMMR0Ex (VBoxRT.so + 0x24fca3)
            #3  0x00007f9dfd15da11 _ZL15vmmR3LogFlusherP11RTTHREADINTPv (VBoxVMM.so + 0x15da11)
            #4  0x00007f9e1e38660c rtThreadMain (VBoxRT.so + 0x18660c)
            #5  0x00007f9e1e436e7d _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x236e7d)
            #6  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #7  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)

            Stack trace of thread 5036:
            #0  0x00007f9e1e6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
            #1  0x00007f9e1e688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
            #2  0x00007f9e0c8db49c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb49c)
            #3  0x00007f9e0c8d8a65 n/a (libQt5Core.so.5 + 0xd8a65)
            #4  0x00007f9e0c8d55fc n/a (libQt5Core.so.5 + 0xd55fc)
            #5  0x00007f9e1e688e86 start_thread (libc.so.6 + 0x88e86)
            #6  0x00007f9e1e70fd30 __clone3 (libc.so.6 + 0x10fd30)
            ELF object binary architecture: AMD x86-64

  ```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Booting the machine from UI or CLI:
```
VirtualBoxVM --startvm 'Windows 10'
zsh: segmentation fault (core dumped)  VirtualBoxVM --startvm 'Windows 10'
```
2. Check logs: `journalctl --boot 0`

### Expected behavior
Booting succesfully the virtual machine.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
`nixpkgs` versión (from `flake.lock`):
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1678819893,
        "narHash": "sha256-lfA6WGdxPsPkBK5Y19ltr5Sn7v7MlT+jpZ4nUgco0Xs=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "7067edc68c035e21780259ed2d26e1f164addaa2",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
### Notify maintainers

@svanderburg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.6, NixOS, 23.05 (Stoat), 23.05.20230314.7067edc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/rmw0kq593g38kj9dwpg5ka81bbskh9dm-source`
```
Thanks! Let me know how can I help!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221346
