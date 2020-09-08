From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Tue, 08 Sep 2020 09:11:38 +0000
Message-ID: <95104.c688734758@nixpkgs.nixlore.dev>
In-Reply-To: <95104@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#issuecomment-688734758
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased my module on @erikarvstedt's changes. The speed and size improvements are great.

Everything compiles fine, but when I try to connect to the BTCPayServer URL I get the following error:
```
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]: fail: Microsoft.AspNetCore.Server.Kestrel: Connection id "0HM2JQQG2QAKN", Request id "0HM2JQQG2QAKN:00000002": An unhandled exception was thrown by the application.
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]: System.NullReferenceException: Object reference not set to an instance of an object.
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at BundlerMinifier.FileHelpers.NormalizePath(String path)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at BundlerMinifier.FileHelpers.TrimTrailingPathSeparatorChar(String path)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at BundlerMinifier.FileHelpers.DemandTrailingPathSeparatorChar(String path)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at BundlerMinifier.TagHelpers.BundleTagHelper.GetSrc(String path)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at BundlerMinifier.TagHelpers.BundleTagHelper.Process(TagHelperContext context, TagHelperOutput output)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Razor.TagHelpers.TagHelper.ProcessAsync(TagHelperContext context, TagHelperOutput output)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Razor.Runtime.TagHelpers.TagHelperRunner.RunAsync(TagHelperExecutionContext executionContext)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at AspNetCore.Views_Shared_Header.ExecuteAsync() in /tmp/nix-build-btcpayserver.drv-0/source/BTCPayServer/Views/Shared/Header.cshtml:line 19
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Razor.RazorView.RenderPageCoreAsync(IRazorPage page, ViewContext context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Razor.RazorView.RenderPageAsync(IRazorPage page, ViewContext context, Boolean invokeViewStarts)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Razor.RazorView.RenderAsync(ViewContext context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.TagHelpers.PartialTagHelper.RenderPartialViewAsync(TextWriter writer, Object model, IView view)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.TagHelpers.PartialTagHelper.ProcessAsync(TagHelperContext context, TagHelperOutput output)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Razor.Runtime.TagHelpers.TagHelperRunner.<RunAsync>g__Awaited|0_0(Task task, TagHelperExecutionContext executionContext, Int32 i, Int32 count)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at AspNetCore.Views_Shared__LayoutSimple.<ExecuteAsync>b__10_0()
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Razor.Runtime.TagHelpers.TagHelperExecutionContext.SetOutputContentAsync()
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at AspNetCore.Views_Shared__LayoutSimple.ExecuteAsync() in /tmp/nix-build-btcpayserver.drv-0/source/BTCPayServer/Views/Shared/_LayoutSimple.cshtml:line 2
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Razor.RazorView.RenderPageCoreAsync(IRazorPage page, ViewContext context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Razor.RazorView.RenderPageAsync(IRazorPage page, ViewContext context, Boolean invokeViewStarts)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Razor.RazorView.RenderLayoutAsync(ViewContext context, ViewBufferTextWriter bodyWriter)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Razor.RazorView.RenderAsync(ViewContext context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.ViewFeatures.ViewExecutor.ExecuteAsync(ViewContext viewContext, String contentType, Nullable`1 statusCode)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.ViewFeatures.ViewExecutor.ExecuteAsync(ActionContext actionContext, IView view, ViewDataDictionary viewData, ITempDataDictionary tempData, String contentType, Nullable`1 statusCode)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.ViewFeatures.ViewResultExecutor.ExecuteAsync(ActionContext context, ViewResult result)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.ViewResult.ExecuteResultAsync(ActionContext context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.<InvokeNextResultFilterAsync>g__Awaited|29_0[TFilter,TFilterAsync](ResourceInvoker invoker, Task lastTask, State next, Scope scope, Object state, Boolean isCompleted)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.Rethrow(ResultExecutedContextSealed context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.ResultNext[TFilter,TFilterAsync](State& next, Scope& scope, Object& state, Boolean& isCompleted)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.InvokeResultFilters()
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]: --- End of stack trace from previous location where exception was thrown ---
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.<InvokeNextResourceFilter>g__Awaited|24_0(ResourceInvoker invoker, Task lastTask, State next, Scope scope, Object state, Boolean isCompleted)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.Rethrow(ResourceExecutedContextSealed context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.Next(State& next, Scope& scope, Object& state, Boolean& isCompleted)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.InvokeFilterPipelineAsync()
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]: --- End of stack trace from previous location where exception was thrown ---
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.<InvokeAsync>g__Awaited|17_0(ResourceInvoker invoker, Task task, IDisposable scope)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Routing.EndpointMiddleware.<Invoke>g__AwaitRequestTask|6_0(Endpoint endpoint, Task requestTask, ILogger logger)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Session.SessionMiddleware.Invoke(HttpContext context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Authorization.AuthorizationMiddleware.Invoke(HttpContext context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Authentication.AuthenticationMiddleware.Invoke(HttpContext context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at BTCPayServer.Hosting.BTCPayMiddleware.Invoke(HttpContext httpContext) in /tmp/nix-build-btcpayserver.drv-0/source/BTCPayServer/Hosting/BTCpayMiddleware.cs:line 83
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Diagnostics.StatusCodePagesMiddleware.Invoke(HttpContext context)
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at BTCPayServer.Hosting.HeadersOverrideMiddleware.Invoke(HttpContext httpContext) in /tmp/nix-build-btcpayserver.drv-0/source/BTCPayServer/Hosting/HeadersOverrideMiddleware.cs:line 29
Sep 08 09:07:39 nix-bitcoin btcpayserver[6206]:    at Microsoft.AspNetCore.Server.Kestrel.Core.Internal.Http.HttpProtocol.ProcessRequests[TContext](IHttpApplication`1 application)
```
Could this have to do with `nbxplorer: only install output of 'dotnet publish'` and the fact that we are no longer copying over all the `.cs` files in `BTCPayServer/Hosting`?
