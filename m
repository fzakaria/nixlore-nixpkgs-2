From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: 6.14.44 -> 7.0.83
Date: Wed, 17 Nov 2021 18:25:08 +0000
Message-ID: <144833.c971845504@nixpkgs.nixlore.dev>
In-Reply-To: <144833@nixpkgs.nixlore.dev>
References: <144833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144833#issuecomment-971845504
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, very nice to see picoscope being finally merged, thanks for all the hard work and sorry for not being more active there.

Unfortunately I've encountered a problem with the new version, picotech seems to have already moved/updated the packages again, so I had to run `./update.py`, but after compiling the picoscope7 application would crash on startup showing the crash dialog and printing the following stacktrace to stdout:
``` bash
[wirew0rm@host:~/nixpkgs]$ nix run -f . pkgs.picoscope

[wirew0rm@host:~/nixpkgs]$ picoscope

(PicoScope.GTK:3472976): Gtk-CRITICAL **: 19:11:20.396: gtk_box_pack: assertion '_gtk_widget_get_parent (child) == NULL' failed

(PicoScope.GTK:3472976): Gtk-CRITICAL **: 19:11:20.705: gtk_main_quit: assertion 'main_loops != NULL' failed
[ERROR] FATAL UNHANDLED EXCEPTION: System.Reflection.TargetInvocationException: Exception has been thrown by the target of an invocation. ---> System.Reflection.TargetInvocationException: Exception has been thrown by the target of an invocation. ---> System.Reflection.TargetInvocationException: Exception has been thrown by the target of an invocation. ---> System.ObjectDisposedException: Cannot access a disposed object.
  at System.Reactive.Subjects.Subject`1[T].Subscribe (System.IObserver`1[T] observer) [0x0002b] in <119d2a21efe44a31b59f69221deba97c>:0 
  at System.ObservableExtensions.Subscribe[T] (System.IObservable`1[T] source, System.Action`1[T] onNext) [0x0002d] in <119d2a21efe44a31b59f69221deba97c>:0 
  at PSV.my.a () [0x00011] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.ms..ctor (System.String ays, PSV.nh ayt) [0x00024] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.tv..ctor () [0x000a3] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.at..ctor (Pico.ViewModels.Viewports.ViewportGridSplitterViewModel eo) [0x00029] in <8b56009326414a7fb263a766f37ad916>:0 
  at (wrapper managed-to-native) System.Reflection.RuntimeConstructorInfo.InternalInvoke(System.Reflection.RuntimeConstructorInfo,object,object[],System.Exception&)
  at System.Reflection.RuntimeConstructorInfo.InternalInvoke (System.Object obj, System.Object[] parameters, System.Boolean wrapExceptions) [0x00005] in <45636f44c7d0433e9ac451aad8515d7f>:0 
   --- End of inner exception stack trace ---
  at System.Reflection.RuntimeConstructorInfo.InternalInvoke (System.Object obj, System.Object[] parameters, System.Boolean wrapExceptions) [0x0001a] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Reflection.RuntimeConstructorInfo.DoInvoke (System.Object obj, System.Reflection.BindingFlags invokeAttr, System.Reflection.Binder binder, System.Object[] parameters, System.Globalization.CultureInfo culture) [0x00086] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Reflection.RuntimeConstructorInfo.Invoke (System.Reflection.BindingFlags invokeAttr, System.Reflection.Binder binder, System.Object[] parameters, System.Globalization.CultureInfo culture) [0x00000] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.RuntimeType.CreateInstanceImpl (System.Reflection.BindingFlags bindingAttr, System.Reflection.Binder binder, System.Object[] args, System.Globalization.CultureInfo culture, System.Object[] activationAttributes, System.Threading.StackCrawlMark& stackMark) [0x0022b] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Activator.CreateInstance (System.Type type, System.Reflection.BindingFlags bindingAttr, System.Reflection.Binder binder, System.Object[] args, System.Globalization.CultureInfo culture, System.Object[] activationAttributes) [0x0009c] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Activator.CreateInstance (System.Type type, System.Object[] args) [0x00000] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at Pico.MVVM.ViewLocation.ViewLocator+a.a () [0x00000] in <97437921e5824642a1dc4c4f75e22fe9>:0 
  at Pico.MVVM.ViewLocation.ViewLocator.CreateView (System.Type viewModelType, System.Object[] pObjects) [0x0006a] in <97437921e5824642a1dc4c4f75e22fe9>:0 
  at PSV.au.e (Pico.ViewModels.Viewports.ViewportGridSplitterViewModel[] ey) [0x00044] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.au.b () [0x00027] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.au.a () [0x000d6] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.au..ctor (Pico.ViewModels.Viewports.ViewportGridViewModel ev) [0x000de] in <8b56009326414a7fb263a766f37ad916>:0 
  at (wrapper managed-to-native) System.Reflection.RuntimeConstructorInfo.InternalInvoke(System.Reflection.RuntimeConstructorInfo,object,object[],System.Exception&)
  at System.Reflection.RuntimeConstructorInfo.InternalInvoke (System.Object obj, System.Object[] parameters, System.Boolean wrapExceptions) [0x00005] in <45636f44c7d0433e9ac451aad8515d7f>:0 
   --- End of inner exception stack trace ---
  at System.Reflection.RuntimeConstructorInfo.InternalInvoke (System.Object obj, System.Object[] parameters, System.Boolean wrapExceptions) [0x0001a] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Reflection.RuntimeConstructorInfo.DoInvoke (System.Object obj, System.Reflection.BindingFlags invokeAttr, System.Reflection.Binder binder, System.Object[] parameters, System.Globalization.CultureInfo culture) [0x00086] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Reflection.RuntimeConstructorInfo.Invoke (System.Reflection.BindingFlags invokeAttr, System.Reflection.Binder binder, System.Object[] parameters, System.Globalization.CultureInfo culture) [0x00000] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.RuntimeType.CreateInstanceImpl (System.Reflection.BindingFlags bindingAttr, System.Reflection.Binder binder, System.Object[] args, System.Globalization.CultureInfo culture, System.Object[] activationAttributes, System.Threading.StackCrawlMark& stackMark) [0x0022b] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Activator.CreateInstance (System.Type type, System.Reflection.BindingFlags bindingAttr, System.Reflection.Binder binder, System.Object[] args, System.Globalization.CultureInfo culture, System.Object[] activationAttributes) [0x0009c] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Activator.CreateInstance (System.Type type, System.Object[] args) [0x00000] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at Pico.MVVM.ViewLocation.ViewLocator+a.a () [0x00000] in <97437921e5824642a1dc4c4f75e22fe9>:0 
  at Pico.MVVM.ViewLocation.ViewLocator.CreateView (System.Type viewModelType, System.Object[] pObjects) [0x0006a] in <97437921e5824642a1dc4c4f75e22fe9>:0 
  at PSV.aq.a () [0x0008e] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.aq..ctor (Pico.ViewModels.Viewports.UtilityViewports.UtilityViewportGridViewModel ej) [0x00062] in <8b56009326414a7fb263a766f37ad916>:0 
  at (wrapper managed-to-native) System.Reflection.RuntimeConstructorInfo.InternalInvoke(System.Reflection.RuntimeConstructorInfo,object,object[],System.Exception&)
  at System.Reflection.RuntimeConstructorInfo.InternalInvoke (System.Object obj, System.Object[] parameters, System.Boolean wrapExceptions) [0x00005] in <45636f44c7d0433e9ac451aad8515d7f>:0 
   --- End of inner exception stack trace ---
  at System.Reflection.RuntimeConstructorInfo.InternalInvoke (System.Object obj, System.Object[] parameters, System.Boolean wrapExceptions) [0x0001a] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Reflection.RuntimeConstructorInfo.DoInvoke (System.Object obj, System.Reflection.BindingFlags invokeAttr, System.Reflection.Binder binder, System.Object[] parameters, System.Globalization.CultureInfo culture) [0x00086] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Reflection.RuntimeConstructorInfo.Invoke (System.Reflection.BindingFlags invokeAttr, System.Reflection.Binder binder, System.Object[] parameters, System.Globalization.CultureInfo culture) [0x00000] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.RuntimeType.CreateInstanceImpl (System.Reflection.BindingFlags bindingAttr, System.Reflection.Binder binder, System.Object[] args, System.Globalization.CultureInfo culture, System.Object[] activationAttributes, System.Threading.StackCrawlMark& stackMark) [0x0022b] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Activator.CreateInstance (System.Type type, System.Reflection.BindingFlags bindingAttr, System.Reflection.Binder binder, System.Object[] args, System.Globalization.CultureInfo culture, System.Object[] activationAttributes) [0x0009c] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at System.Activator.CreateInstance (System.Type type, System.Object[] args) [0x00000] in <45636f44c7d0433e9ac451aad8515d7f>:0 
  at Pico.MVVM.ViewLocation.ViewLocator+a.a () [0x00000] in <97437921e5824642a1dc4c4f75e22fe9>:0 
  at Pico.MVVM.ViewLocation.ViewLocator.CreateView (System.Type viewModelType, System.Object[] pObjects) [0x0006a] in <97437921e5824642a1dc4c4f75e22fe9>:0 
  at PSV.me.h () [0x0021c] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.me..ctor (Pico.ViewModels.MainWindow.MainWindowViewModel avr) [0x0023b] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.e.f (System.String k) [0x0004e] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.e.b (System.String[] h) [0x000b9] in <8b56009326414a7fb263a766f37ad916>:0 
  at PSV.e.Main (System.String[] args) [0x0002f] in <8b56009326414a7fb263a766f37ad916>:0 
```
Since the upstream packages are gone, I cannot check against the versions currently in nixpkgs, maybe someone with mono experience has a guess what is going wrong here or someone might be able to reproduce the error or run the current version successfully.

The picoscope6 version was running fine here.
